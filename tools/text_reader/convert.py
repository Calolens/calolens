"""Makes the three files in app/assets/text_reader from PP-OCRv6 tiny.

The official ONNX files are rebuilt in PyTorch, exported to LiteRT and compared
with the originals. The reader keeps only the characters in letters.txt, which
makes it half as large, and the app needs no others.

    python convert.py <folder with det.onnx, rec.onnx, rec.json> <output folder>

The inputs are inference.onnx of PaddlePaddle/PP-OCRv6_tiny_det_onnx and
PaddlePaddle/PP-OCRv6_tiny_rec_onnx on Hugging Face, and preprocessor_config.json
of PaddlePaddle/PP-OCRv6_tiny_rec_safetensors.

requirements.txt names the versions this worked with. A newer jax wrote files that
the older runtime in the app cannot open.
"""

import json
import pathlib
import sys

import numpy as np
import onnx
import torch
from onnx import numpy_helper
from torch.nn import functional as F

FINDER = (1, 3, 960, 960)
READER = (1, 3, 48, 320)
# The same reader for short text, such as one number. It needs half the time.
SHORT = (1, 3, 48, 160)
# Printable ASCII, and what else is on a packet sold in India.
KEEP = [chr(c) for c in range(33, 127)] + list("°±·×\u2013\u2014‘’“”•…₹€£®©™½¼¾≤≥éèêëàâäáãåçñöôóòõüûùúíîïßøæ") + [" "]


class Graph(torch.nn.Module):
    """Runs an ONNX graph in PyTorch. It knows only what these two need."""

    def __init__(self, path, keep=None):
        super().__init__()
        graph = onnx.load(path).graph
        self.values = {i.name: self._tensor(i) for i in graph.initializer}
        self.nodes = [
            (n.op_type, list(n.input), list(n.output),
             {a.name: onnx.helper.get_attribute_value(a) for a in n.attribute})
            for n in graph.node
        ]
        for op, _, out, a in self.nodes:
            if op == "Constant":
                self.values[out[0]] = self._tensor(a["value"])
        self.nodes = [n for n in self.nodes if n[0] != "Constant"]
        # Sizes have to be plain numbers, or the export can't fix them.
        for op, inputs, _, a in self.nodes:
            if op == "Resize":
                a["scale"] = int(self.values[inputs[2]][-1])
            elif op in ("Squeeze", "Unsqueeze", "ReduceMean") and len(inputs) > 1:
                a["axes"] = sorted(self.values[inputs[1]].tolist())
        self.input = graph.input[0].name
        self.output = graph.output[0].name
        if keep:
            size = max(keep) + 1
            for name, v in self.values.items():
                if v.is_floating_point() and v.ndim and v.shape[-1] >= size:
                    self.values[name] = v[..., keep].clone()

    @staticmethod
    def _tensor(t):
        return torch.from_numpy(np.array(numpy_helper.to_array(t)))

    def forward(self, x):
        v = dict(self.values)
        v[self.input] = x
        for op, inputs, outputs, a in self.nodes:
            args = [v[i] if i else None for i in inputs]
            v[outputs[0]] = getattr(self, "_" + op.lower())(a, *args)
        return v[self.output]

    def _identity(self, a, x):
        return x

    def _add(self, a, x, y):
        return x + y

    def _mul(self, a, x, y):
        return x * y

    def _div(self, a, x, y):
        return x / y

    def _erf(self, a, x):
        return torch.erf(x)

    def _relu(self, a, x):
        return F.relu(x)

    def _sigmoid(self, a, x):
        return torch.sigmoid(x)

    def _hardsigmoid(self, a, x):
        y = a["alpha"] * x + a["beta"]
        return F.relu(y) - F.relu(y - 1.0)

    def _softmax(self, a, x):
        return torch.softmax(x, a.get("axis", -1))

    def _matmul(self, a, x, y):
        return x @ y

    def _concat(self, a, *xs):
        return torch.cat(xs, a["axis"])

    def _transpose(self, a, x):
        return x.permute(*a["perm"])

    def _squeeze(self, a, x, _=None):
        for i in reversed(a["axes"]):
            x = x.squeeze(i)
        return x

    def _unsqueeze(self, a, x, _=None):
        for i in a["axes"]:
            x = x.unsqueeze(i)
        return x

    def _reducemean(self, a, x, _=None):
        for i in a["axes"]:
            x = x.mean(i, keepdim=bool(a.get("keepdims", 1)))
        return x

    def _globalaveragepool(self, a, x):
        return x.mean(3, keepdim=True).mean(2, keepdim=True)

    def _averagepool(self, a, x):
        assert not any(a["pads"])
        return F.avg_pool2d(x, a["kernel_shape"], a["strides"])

    def _maxpool(self, a, x):
        assert a["kernel_shape"] == [2, 2] and a["strides"] == [1, 1]
        return F.max_pool2d(F.pad(x, (0, 1, 0, 1), value=-1e9), 2, 1)

    def _batchnormalization(self, a, x, scale, bias, mean, var):
        shape = [1, -1] + [1] * (x.ndim - 2)
        k = scale / torch.sqrt(var + a["epsilon"])
        return x * k.reshape(shape) + (bias - mean * k).reshape(shape)

    def _conv(self, a, x, w, b=None):
        top, left, bottom, right = a.get("pads", [0, 0, 0, 0])
        if a.get("auto_pad", b"NOTSET") == b"SAME_UPPER":
            assert a["strides"] == [1, 1] and list(w.shape[2:]) == [2, 2]
            bottom = right = 1
        if (top, left) != (bottom, right):
            x, top, left = F.pad(x, (left, right, top, bottom)), 0, 0
        return F.conv2d(x, w, b, a["strides"], (top, left), a["dilations"], a["group"])

    def _convtranspose(self, a, x, w, b=None):
        assert not any(a.get("pads", [0]))
        return F.conv_transpose2d(x, w, b, a["strides"], groups=a.get("group", 1))

    def _resize(self, a, x, *_):
        assert a["mode"] == b"nearest"
        return F.interpolate(x, scale_factor=a["scale"], mode="nearest")


def convert(path, shape, target, keep=None):
    import litert_torch
    import onnxruntime
    from ai_edge_litert.interpreter import Interpreter
    from ai_edge_quantizer import qtyping, quantizer, recipe

    net = Graph(path, keep).eval()
    x = torch.rand(shape) * 2 - 1
    full = str(target) + ".full"
    litert_torch.convert(net, (x,)).export(full)
    # Half precision for the weights: half the size, the same text.
    q = quantizer.Quantizer(full)
    q.update_quantization_recipe(
        ".*",
        qtyping.TFLOperationName.ALL_SUPPORTED,
        qtyping.OpQuantizationConfig(
            weight_tensor_config=qtyping.TensorQuantizationConfig(16, dtype=qtyping.TensorDataType.FLOAT),
            compute_precision=qtyping.ComputePrecision.FLOAT,
            explicit_dequantize=True,
        ),
        algorithm_key=recipe.AlgorithmName.FLOAT_CASTING,
    )
    q.quantize().export_model(str(target), overwrite=True)

    session = onnxruntime.InferenceSession(str(path))
    want = session.run(None, {session.get_inputs()[0].name: x.numpy()})[0]
    if keep is not None:
        want = want[..., keep]
        want = want / want.sum(-1, keepdims=True)
    for file in (full, str(target)):
        i = Interpreter(file)
        i.allocate_tensors()
        i.set_tensor(i.get_input_details()[0]["index"], x.numpy())
        i.invoke()
        got = i.get_tensor(i.get_output_details()[0]["index"])
        print(file, pathlib.Path(file).stat().st_size, "largest difference", np.abs(got - want).max())


def main():
    source, target = map(pathlib.Path, sys.argv[1:])
    target.mkdir(exist_ok=True)
    letters = json.loads((source / "rec.json").read_text())["character_list"]
    keep = [0] + [i for i, c in enumerate(letters) if i and c in KEEP]
    which = {c for c in KEEP} - {letters[i] for i in keep}
    print("not known to the reader:", "".join(sorted(which)))
    (target / "letters.txt").write_text("\n".join([""] + [letters[i] for i in keep[1:]]))
    convert(source / "det.onnx", FINDER, target / "finder.tflite")
    convert(source / "rec.onnx", READER, target / "reader.tflite", keep)
    convert(source / "rec.onnx", SHORT, target / "reader_short.tflite", keep)


if __name__ == "__main__":
    main()
