import 'dart:async';
import 'dart:math' as math;

import 'package:camera/camera.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sensors_plus/sensors_plus.dart';

import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/finder.dart';
import 'camera_hint.dart';

/// Why there is no live picture.
enum CameraFailure { denied, broken }

/// The camera for meals, apart from the page so that tests can bring theirs.
abstract class MealCamera {
  /// Throws a [CameraFailure].
  Future<void> open();

  /// The live picture, which fills the room it gets.
  Widget view();

  /// How bright the picture is now, from 0 to 255, or null.
  Future<double?> light();

  /// The photo, and the quarter turns that it needs.
  Future<XFile> shoot();

  /// False when the phone has no lamp.
  Future<bool> lamp({required bool on});

  Future<void> close();
}

final mealCameraProvider = Provider<MealCamera Function()>(
  (_) => PhoneMealCamera.new,
);

/// How the phone is held. Silent on phones without a motion sensor.
final holdProvider = Provider<Stream<Hold> Function()>(
  (_) =>
      () => accelerometerEventStream(
        samplingPeriod: const Duration(milliseconds: 60),
      ).map((e) => Hold(e.x, e.y, e.z)),
);

class PhoneMealCamera implements MealCamera {
  CameraController? _camera;

  @override
  Future<void> open() async {
    try {
      final all = await availableCameras();
      final back = all
          .where((c) => c.lensDirection == CameraLensDirection.back)
          .firstOrNull;
      final use = back ?? all.firstOrNull;
      if (use == null) throw CameraFailure.broken;
      final c = _camera = CameraController(
        use,
        ResolutionPreset.veryHigh,
        enableAudio: false,
      );
      await c.initialize();
      // The phone's own flash would fire in a restaurant.
      await c.setFlashMode(FlashMode.off).onError<CameraException>((_, _) {});
    } on CameraException catch (e) {
      await close();
      throw e.code.startsWith('CameraAccess')
          ? CameraFailure.denied
          : CameraFailure.broken;
    } on PlatformException {
      await close();
      throw CameraFailure.broken;
    } on MissingPluginException {
      throw CameraFailure.broken;
    }
  }

  @override
  Widget view() {
    final c = _camera;
    if (c == null || !c.value.isInitialized) return const SizedBox.shrink();
    return ValueListenableBuilder(
      valueListenable: c,
      builder: (context, v, _) {
        final wide = MediaQuery.orientationOf(context) == Orientation.landscape;
        final long = v.previewSize?.longestSide ?? 16;
        final short = v.previewSize?.shortestSide ?? 9;
        return ClipRect(
          child: FittedBox(
            fit: BoxFit.cover,
            child: SizedBox(
              width: wide ? long : short,
              height: wide ? short : long,
              child: CameraPreview(c),
            ),
          ),
        );
      },
    );
  }

  @override
  Future<double?> light() async {
    final c = _camera;
    if (c == null || !c.value.isInitialized || c.value.isStreamingImages) {
      return null;
    }
    // One picture is enough. A running stream would copy thirty a second.
    final first = Completer<double?>();
    try {
      await c.startImageStream((image) {
        if (!first.isCompleted) first.complete(_brightness(image));
      });
      return await first.future.timeout(
        const Duration(seconds: 2),
        onTimeout: () => null,
      );
    } finally {
      if (c.value.isStreamingImages) await c.stopImageStream();
    }
  }

  @override
  Future<XFile> shoot() async {
    final c = _camera!;
    // The same frame of reference on every phone. The page turns the photo.
    await c.lockCaptureOrientation(DeviceOrientation.portraitUp);
    return c.takePicture();
  }

  @override
  Future<bool> lamp({required bool on}) async {
    try {
      await _camera?.setFlashMode(on ? FlashMode.torch : FlashMode.off);
      return true;
    } on CameraException {
      return false;
    }
  }

  @override
  Future<void> close() async {
    final c = _camera;
    _camera = null;
    try {
      await c?.dispose();
    } on Exception {
      // It is gone either way.
    }
  }
}

/// The mean of about a thousand points. The first plane is the brightness on
/// Android. An iPhone has one plane with four bytes a point, and the last of
/// them is no colour.
double? _brightness(CameraImage image) {
  final bytes = image.planes.firstOrNull?.bytes;
  if (bytes == null || bytes.isEmpty) return null;
  final step = math.max(1, bytes.length ~/ 997) | 1;
  final colours = image.planes.length == 1;
  var sum = 0, n = 0;
  for (var i = 0; i < bytes.length; i += step) {
    if (colours && i % 4 == 3) continue;
    sum += bytes[i];
    n++;
  }
  return n == 0 ? null : sum / n;
}

/// The live picture with its corners, and one pill that says what would make
/// the photo better.
///
/// It opens with the drawing of a plate, which shrinks into the pill.
class CameraCard extends StatefulWidget {
  const CameraCard({
    required this.video,
    required this.hint,
    required this.blink,
    super.key,
  });

  /// Null until the camera is open.
  final Widget? video;
  final CameraHint hint;

  /// The photo is being taken.
  final bool blink;

  @override
  State<CameraCard> createState() => _CameraCardState();
}

class _CameraCardState extends State<CameraCard>
    with SingleTickerProviderStateMixin {
  final _sign = GlobalKey();

  /// Long enough to read four words, also when the camera is quick.
  late final _way = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1300),
  );
  late final _shrink = CurvedAnimation(
    parent: _way,
    curve: const Interval(0.62, 1, curve: Motion.curve),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) _way.value = 1;
    _go();
  }

  @override
  void didUpdateWidget(CameraCard old) {
    super.didUpdateWidget(old);
    _go();
  }

  /// Not `isCompleted`, which is also true after the wait for a slow camera.
  bool get _done => _way.value == 1;

  /// The drawing waits for the camera before it leaves.
  void _go() {
    if (_done) return;
    widget.video == null
        ? _way.animateTo(0.6, duration: const Duration(milliseconds: 780))
        : _way.forward();
  }

  @override
  void dispose() {
    _shrink.dispose();
    _way.dispose();
    super.dispose();
  }

  String _words(AppLocalizations l) => switch (widget.hint) {
    CameraHint.plate => l.photoTipTitle,
    CameraHint.light => l.hintLight,
    CameraHint.tilt => l.hintTilt,
    CameraHint.above => l.hintAbove,
  };

  /// Where the small plate of the pill stands on this card.
  Rect? _end() {
    final sign = _sign.currentContext?.findRenderObject() as RenderBox?;
    final card = context.findRenderObject() as RenderBox?;
    if (sign == null || card == null || !sign.hasSize || !card.hasSize) {
      return null;
    }
    return sign.localToGlobal(Offset.zero, ancestor: card) & sign.size;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, warns = widget.hint != CameraHint.plate;
    return ClipRRect(
      borderRadius: Radii.card,
      child: ColoredBox(
        color: Hue.bone,
        child: LayoutBuilder(
          builder: (context, room) => Stack(
            fit: StackFit.expand,
            children: [
              if (widget.video case final video?)
                Semantics(
                  image: true,
                  label: l.liveCamera,
                  child: ExcludeSemantics(child: video),
                ),
              const CustomPaint(painter: _Corners()),
              if (widget.blink) const ColoredBox(color: Hue.bone),
              // The pill, below the drawing while that is on its way.
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.all(Gap.x18),
                  child: FadeTransition(
                    opacity: _shrink,
                    child: Semantics(
                      liveRegion: true,
                      child: AnimatedContainer(
                        duration: Motion.of(context, Motion.quick),
                        padding: const EdgeInsetsDirectional.fromSTEB(
                          Gap.x9,
                          Gap.x7,
                          Gap.x18,
                          Gap.x7,
                        ),
                        decoration: BoxDecoration(
                          color: warns ? Hue.ask : Hue.white,
                          borderRadius: Radii.button,
                          border: const Border.fromBorderSide(hairline),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          spacing: Gap.x9,
                          children: [
                            AnimatedBuilder(
                              animation: _way,
                              builder: (_, child) =>
                                  Opacity(opacity: _done ? 1 : 0, child: child),
                              child: SizedBox.square(
                                key: _sign,
                                dimension: Gap.x26,
                                child: Center(
                                  child: switch (widget.hint) {
                                    CameraHint.plate => const CustomPaint(
                                      size: Size.square(Gap.x26),
                                      painter: PlatePainter(),
                                    ),
                                    CameraHint.light => const Icon(
                                      AppIcons.idea,
                                      size: 21,
                                    ),
                                    CameraHint.tilt => const _Lean(up: false),
                                    CameraHint.above => const _Lean(up: true),
                                  },
                                ),
                              ),
                            ),
                            Flexible(
                              child: Text(
                                _words(l),
                                // It must not cover the whole picture.
                                textScaler: MediaQuery.textScalerOf(context)
                                    .clamp(maxScaleFactor: 1.4),
                                style: context.text.bodyMedium,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              // The drawing and its words, which leave first.
              AnimatedBuilder(
                animation: _way,
                builder: (context, _) {
                  if (_done) return const SizedBox.shrink();
                  final size = room.biggest, v = _shrink.value;
                  final d = math.min(size.width * 0.6, size.height * 0.5);
                  final start = Rect.fromCenter(
                    center: Offset(size.width / 2, size.height * 0.42),
                    width: d,
                    height: d,
                  );
                  final at = v == 0 ? start : Rect.lerp(start, _end(), v)!;
                  return IgnorePointer(
                    child: ExcludeSemantics(
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: ColoredBox(
                              color: Hue.bone.withValues(alpha: 1 - v),
                            ),
                          ),
                          Positioned.fromRect(
                            rect: at,
                            child: const CustomPaint(painter: PlatePainter()),
                          ),
                          Positioned(
                            left: Gap.x18,
                            right: Gap.x18,
                            top: start.bottom + Gap.x9,
                            child: Opacity(
                              opacity: (1 - v * 3).clamp(0, 1),
                              child: Text(
                                l.photoTipTitle,
                                textAlign: TextAlign.center,
                                maxLines: 3,
                                style: context.text.headlineSmall,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A phone that leans the way the hand should move it.
class _Lean extends StatelessWidget {
  const _Lean({required this.up});

  final bool up;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder(
    tween: Tween<double>(begin: up ? 0 : -math.pi / 2, end: -math.pi / 4),
    duration: Motion.of(context, Motion.count),
    curve: Motion.curve,
    builder: (_, turn, child) => Transform.rotate(angle: turn, child: child),
    child: const Icon(AppIcons.phone, size: 21),
  );
}

class _Corners extends CustomPainter {
  const _Corners();

  @override
  void paint(Canvas canvas, Size size) => paintFinder(
    canvas,
    (Offset.zero & size).deflate(Gap.x13),
    arm: Gap.x26,
    onVideo: true,
  );

  @override
  bool shouldRepaint(_Corners old) => false;
}

/// A plate as the camera should see it: whole, and a little from the side.
class PlatePainter extends CustomPainter {
  const PlatePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final line = Paint()
      ..color = Hue.carbon
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final small = size.shortestSide < 40;
    final c = size.center(Offset.zero), r = size.shortestSide * 0.48;
    const lean = 0.76;
    void disc(Offset at, double radius, Color fill) {
      final box = Rect.fromCenter(
        center: c + Offset(at.dx, at.dy * lean),
        width: radius * 2,
        height: radius * 2 * lean,
      );
      canvas
        ..drawOval(box, Paint()..color = fill)
        ..drawOval(box, line);
    }

    disc(Offset.zero, r, Hue.white);
    if (!small) disc(Offset.zero, r * 0.9, Hue.bone);
    disc(Offset(-r * 0.4, -r * 0.36), r * 0.29, Hue.pink);
    disc(Offset(r * 0.36, -r * 0.4), r * 0.29, Hue.yellow);
    disc(Offset(r * 0.46, r * 0.28), r * 0.29, Hue.blue);
    if (!small) disc(Offset(-r * 0.29, r * 0.36), r * 0.37, Hue.white);
  }

  @override
  bool shouldRepaint(PlatePainter old) => false;
}

/// The one large button of the camera.
class Shutter extends StatelessWidget {
  const Shutter({required this.onTap, super.key});

  static const size = Gap.x70;

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    enabled: onTap != null,
    label: context.l.takePhoto,
    onTap: onTap,
    child: ExcludeSemantics(
      child: AnimatedOpacity(
        duration: Motion.of(context, Motion.quick),
        opacity: onTap == null ? 0.4 : 1,
        child: Container(
          width: size,
          height: size,
          padding: const EdgeInsets.all(Gap.x4),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Hue.white,
            border: Border.fromBorderSide(hairline),
          ),
          child: Material(
            color: Hue.lime,
            shape: const CircleBorder(side: hairline),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              child: const Icon(AppIcons.camera, size: 26),
            ),
          ),
        ),
      ),
    ),
  );
}
