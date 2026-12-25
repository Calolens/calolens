import 'dart:async';
import 'dart:io';

import 'package:ai_core/ai_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

import '../../core/ai_log.dart';
import '../../core/diary.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import 'ai_failure.dart';
import 'analyser.dart';

/// The longest recording Sarvam accepts in one request.
const maxRecording = Duration(seconds: 29);

/// Log a meal by speaking or typing.
class SpeakScreen extends ConsumerStatefulWidget {
  const SpeakScreen({required this.slot, super.key});

  final MealSlot slot;

  @override
  ConsumerState<SpeakScreen> createState() => _SpeakScreenState();
}

enum _Step { idle, recording, transcribing, analysing }

class _SpeakScreenState extends ConsumerState<SpeakScreen> {
  final _text = TextEditingController();
  AudioRecorder? _mic;
  final _clock = Stopwatch();
  final _level = ValueNotifier<double>(0);
  StreamSubscription<Amplitude>? _levels;
  Timer? _tick;
  _Step _step = _Step.idle;
  bool _spoken = false;
  Object? _error;
  String? _notice;

  @override
  void dispose() {
    _tick?.cancel();
    _levels?.cancel();
    _level.dispose();
    // Leaving in the middle of a recording throws it away.
    _mic?.cancel().whenComplete(_mic!.dispose).ignore();
    _text.dispose();
    super.dispose();
  }

  Future<void> _toggleMic(ActiveAi ai) async {
    if (_step == _Step.recording) return _stop(ai);
    final l = context.l;
    setState(() {
      _error = null;
      _notice = null;
    });
    final recorder = _mic ??= AudioRecorder();
    try {
      if (!await recorder.hasPermission()) {
        if (mounted) setState(() => _notice = l.micDenied);
        return;
      }
      final dir = await getTemporaryDirectory();
      await recorder.start(
        const RecordConfig(
          encoder: AudioEncoder.wav,
          sampleRate: 16000,
          numChannels: 1,
        ),
        path: p.join(dir.path, 'meal.wav'),
      );
    } on Exception {
      if (mounted) setState(() => _notice = l.micFailed);
      return;
    }
    if (!mounted) return;
    Feel.add();
    _levels = recorder
        .onAmplitudeChanged(const Duration(milliseconds: 90))
        // Speech is roughly between -45 dB and -5 dB.
        .listen((a) => _level.value = ((a.current + 45) / 40).clamp(0, 1));
    _clock
      ..reset()
      ..start();
    _tick = Timer.periodic(const Duration(milliseconds: 250), (_) {
      if (_clock.elapsed >= maxRecording) {
        _stop(ai);
      } else {
        setState(() {});
      }
    });
    setState(() => _step = _Step.recording);
  }

  Future<void> _stop(ActiveAi ai) async {
    _tick?.cancel();
    _levels?.cancel();
    _level.value = 0;
    _clock.stop();
    Feel.add();
    setState(() => _step = _Step.transcribing);
    final path = await _mic!.stop();
    if (path == null) {
      if (mounted) setState(() => _step = _Step.idle);
      return;
    }
    final file = File(path);
    final wav = await file.readAsBytes();
    // The recording is never kept, whatever happens next.
    await file.delete();
    try {
      final dishes = await ref.read(foodsProvider).dishes();
      final (r, _) = await ref
          .read(aiLogProvider)
          .run(
            ai.provider.id,
            'speech',
            () => ai.provider.transcriber!.transcribe(
              AudioInput(
                wav,
                keyterms: [for (final d in dishes.take(50)) d.name],
              ),
            ),
            cost: ai.setup.vendor == AiVendor.sarvam
                ? speechCost(_clock.elapsed)
                : null,
          );
      if (!mounted) return;
      _text.text = [
        if (_text.text.trim().isNotEmpty) _text.text.trim(),
        r.value,
      ].join(', ');
      _spoken = true;
      await _analyse(ai);
    } on AiException catch (e) {
      if (mounted) {
        setState(() {
          _step = _Step.idle;
          _error = e;
        });
      }
    }
  }

  Future<void> _analyse(ActiveAi? ai) async {
    final text = _text.text.trim();
    if (text.isEmpty) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _step = _Step.analysing;
      _error = null;
      _notice = null;
    });
    final analyser = ref.read(analyserProvider);
    final day = ref.read(selectedDayProvider);
    try {
      final draft = ai == null
          ? await analyser.offlineText(text, day, widget.slot)
          : await analyser.aiText(ai, text, day, widget.slot, spoken: _spoken);
      if (!mounted) return;
      if (draft.items.isEmpty) {
        setState(() {
          _step = _Step.idle;
          _notice = context.l.noFoodInText;
        });
        return;
      }
      context.pushReplacement('/review', extra: draft);
    } on AiException catch (e) {
      if (mounted) {
        setState(() {
          _step = _Step.idle;
          _error = e;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final ai = ref.watch(activeAiProvider).value;
    final canSpeak = ai?.provider.transcriber != null;
    final busy = _step == _Step.transcribing || _step == _Step.analysing;
    final recording = _step == _Step.recording;
    // Someone typing needs the room above the keyboard for the text.
    final typing =
        MediaQuery.viewInsetsOf(context).bottom > 0 &&
        _text.text.isNotEmpty &&
        _step == _Step.idle;
    return AppPage(
      title: l.speakTitle,
      note: ai == null ? l.staysOnPhone : l.textGoesTo(ai.name),
      action: FilledButton(
        onPressed: busy || recording || _text.text.trim().isEmpty
            ? null
            : () => _analyse(ai),
        child: BusyLabel(l.findFoods, busy: busy),
      ),
      children: [
        TextField(
          controller: _text,
          minLines: 3,
          maxLines: 6,
          maxLength: 500,
          enabled: !busy && !recording,
          textCapitalization: TextCapitalization.sentences,
          style: context.text.titleMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: l.speakHint,
            counterText: '',
            contentPadding: const EdgeInsets.all(20),
          ),
          onChanged: (_) => setState(() => _spoken = false),
        ),
        const SizedBox(height: 20),
        if (!typing && (canSpeak || ai != null)) ...[
          Center(
            child: _MicButton(
              recording: recording,
              level: _level,
              progress:
                  _clock.elapsedMilliseconds / maxRecording.inMilliseconds,
              onPressed: canSpeak && !busy ? () => _toggleMic(ai!) : null,
            ),
          ),
          const SizedBox(height: 8),
        ],
        if (!typing)
          Semantics(
            liveRegion: true,
            child: Text(
              switch (_step) {
                _Step.recording => l.listening,
                _Step.transcribing => l.transcribing(ai?.name ?? ''),
                _Step.analysing =>
                  ai == null ? l.matching : l.analysing(ai.name),
                _Step.idle when canSpeak => l.tapToSpeak,
                _Step.idle when ai == null => l.speakNeedsProvider,
                _Step.idle => l.speakUnsupported(ai!.name),
              },
              textAlign: TextAlign.center,
              style: context.text.bodyMedium?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
          ),
        if (ai == null && !busy) ...[
          const SizedBox(height: 12),
          Center(
            child: OutlinedButton.icon(
              onPressed: () => context.push('/ai'),
              icon: const Icon(Icons.mic_none_rounded),
              label: Text(l.setUpAi),
            ),
          ),
        ],
        if (_notice != null) ...[
          const SizedBox(height: 16),
          AskBox(child: Text(_notice!)),
        ],
        if (_error != null && ai != null) ...[
          const SizedBox(height: 16),
          AiFailure(
            error: _error!,
            provider: ai.name,
            offlineLabel: _text.text.trim().isEmpty ? null : l.workOffline,
            onOffline: () => _analyse(null),
          ),
        ],
        // Below the microphone, which must not move between start and stop.
        if (_text.text.isEmpty && _step == _Step.idle) ...[
          const SizedBox(height: 28),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(l.tryExample, style: context.text.bodySmall),
          ),
          const SizedBox(height: 4),
          Wrap(
            spacing: 8,
            runSpacing: MediaQuery.textScalerOf(context).scale(1) > 1.15
                ? 8
                : 0,
            children: [
              for (final e in [l.example1, l.example2, l.example3])
                ActionChip(
                  label: Text(e),
                  onPressed: () {
                    Feel.select();
                    setState(() {
                      _spoken = false;
                      _text.text = e;
                    });
                  },
                ),
            ],
          ),
        ],
      ],
    );
  }
}

/// A large microphone. Rings around it follow the voice, and the outer line
/// shows how much time is left.
class _MicButton extends StatelessWidget {
  const _MicButton({
    required this.recording,
    required this.level,
    required this.progress,
    required this.onPressed,
  });

  final bool recording;
  final ValueNotifier<double> level;
  final double progress;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final p = context.palette, still = MediaQuery.disableAnimationsOf(context);
    return SizedBox.square(
      dimension: 168,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (recording) ...[
            if (!still)
              ValueListenableBuilder(
                valueListenable: level,
                builder: (_, v, _) => AnimatedContainer(
                  duration: const Duration(milliseconds: 120),
                  width: 112 + 52 * v,
                  height: 112 + 52 * v,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: p.energy.withValues(alpha: 0.16),
                  ),
                ),
              ),
            SizedBox.square(
              dimension: 120,
              child: CircularProgressIndicator(
                value: progress.clamp(0, 1),
                strokeWidth: 5,
                strokeCap: StrokeCap.round,
                color: p.energy,
                backgroundColor: p.track,
              ),
            ),
          ],
          CircleButton(
            icon: recording ? Icons.stop_rounded : Icons.mic_rounded,
            label: recording ? context.l.stopRecording : context.l.logSpeak,
            filled: true,
            size: 96,
            onTap: onPressed,
          ),
        ],
      ),
    );
  }
}
