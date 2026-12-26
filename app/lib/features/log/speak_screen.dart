import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:ai_core/ai_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

import '../../core/ai_log.dart';
import '../../core/diary.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/surfaces.dart';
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

  /// Why the microphone did not start.
  String? _micProblem;
  bool _nothingFound = false;
  final _note = GlobalKey();

  /// How loud each part of the recording was, for the ring.
  final _heard = List<double>.filled(_Ring.parts, 0);
  final _field = FocusNode();
  bool _opened = false;

  @override
  void dispose() {
    _tick?.cancel();
    _levels?.cancel();
    _level.dispose();
    // Leaving in the middle of a recording throws it away.
    _mic?.cancel().whenComplete(_mic!.dispose).ignore();
    _text.dispose();
    _field.dispose();
    super.dispose();
  }

  void _clearProblems() {
    _error = null;
    _micProblem = null;
    _nothingFound = false;
  }

  /// The part of the longest recording that has passed, from 0 to 1.
  double get _passed =>
      _clock.elapsedMicroseconds / maxRecording.inMicroseconds;

  Future<void> _toggleMic(ActiveAi ai) async {
    if (_step == _Step.recording) return _stop(ai);
    final l = context.l;
    FocusScope.of(context).unfocus();
    setState(_clearProblems);
    final recorder = _mic ??= AudioRecorder();
    try {
      if (!await recorder.hasPermission()) {
        if (mounted) setState(() => _micProblem = l.micDenied);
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
      if (mounted) setState(() => _micProblem = l.micFailed);
      return;
    }
    if (!mounted) return;
    Feel.add();
    _levels = recorder
        .onAmplitudeChanged(const Duration(milliseconds: 90))
        // Speech is roughly between -45 dB and -5 dB.
        .listen((a) {
          final v = ((a.current + 45) / 40).clamp(0.0, 1.0);
          final at = (_passed * _Ring.parts).floor().clamp(0, _Ring.parts - 1);
          _heard[at] = math.max(_heard[at], v);
          _level.value = v;
        });
    _heard.fillRange(0, _Ring.parts, 0);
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

  void _silence() {
    _tick?.cancel();
    _levels?.cancel();
    _level.value = 0;
    _clock.stop();
    Feel.add();
  }

  /// Throws the recording away and stays here.
  Future<void> _discard() async {
    _silence();
    setState(() => _step = _Step.idle);
    await _mic?.cancel();
  }

  Future<void> _stop(ActiveAi ai) async {
    if (_step != _Step.recording) return;
    _silence();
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
    if (!mounted) return;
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
        showTop(context);
      }
    }
  }

  Future<void> _analyse(ActiveAi? ai) async {
    final text = _text.text.trim();
    if (text.isEmpty) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _step = _Step.analysing;
      _clearProblems();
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
          _nothingFound = true;
        });
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final note = _note.currentContext;
          if (note != null) Scrollable.ensureVisible(note, alignment: 1);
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
        showTop(context);
      }
    }
  }

  /// Without speech, typing is the only way, so the keyboard comes at once.
  void _openKeyboard() {
    if (_opened) return;
    _opened = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _field.requestFocus();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final found = ref.watch(activeAiProvider);
    final ai = found.value;
    // Known before the provider is ready, so that the page never jumps.
    final hasAi =
        ref.watch(settingsProvider.select((s) => s.providerId)) != null &&
        (found.isLoading || ai != null);
    final canSpeak = hasAi && (ai == null || ai.provider.transcriber != null);
    final busy = _step == _Step.transcribing || _step == _Step.analysing;
    final recording = _step == _Step.recording;
    final empty = _text.text.trim().isEmpty;
    final speakAgain = _error != null && empty;
    // The hero makes room for the keyboard and for a problem.
    final small =
        !recording &&
        !(busy && hasAi) &&
        (!canSpeak ||
            _error != null ||
            _micProblem != null ||
            MediaQuery.viewInsetsOf(context).bottom > 0);
    if (!canSpeak) _openKeyboard();
    void talk() {
      if (ai != null) _toggleMic(ai);
    }

    return AppPage(
      title: l.speakTitle,
      note: ai == null ? l.staysOnPhone : l.textGoesTo(ai.name),
      action: FilledButton(
        onPressed: recording
            ? () => _stop(ai!)
            : busy || empty
            ? null
            : () => _analyse(ai),
        child: BusyLabel(recording ? l.done : l.findFoods, busy: busy),
      ),
      children: [
        if (_error != null && ai != null)
          Padding(
            padding: const EdgeInsets.only(bottom: Gap.x13),
            child: AiFailure(
              error: _error!,
              provider: ai.name,
              offlineLabel: empty ? null : l.workOffline,
              onOffline: () => _analyse(null),
              retryLabel: speakAgain ? l.speakAgain : null,
              onRetry: speakAgain ? talk : () => _analyse(ai),
            ),
          ),
        if (_micProblem != null)
          Padding(
            padding: const EdgeInsets.only(bottom: Gap.x13),
            child: ProblemCard(
              title: l.noMicrophone,
              text: _micProblem!,
              steps: [(icon: AppIcons.mic, label: l.tryAgain, onTap: talk)],
            ),
          ),
        AnimatedSize(
          duration: Motion.of(context, Motion.move),
          curve: Motion.curve,
          alignment: Alignment.topCenter,
          child: !small
              ? _Talk(
                  step: _step,
                  level: _level,
                  heard: _heard,
                  passed: _passed,
                  provider: ai?.name ?? '',
                  onTap: busy || ai == null ? null : talk,
                )
              : speakAgain || _micProblem != null
              ? const SizedBox(width: double.infinity)
              : _TalkRow(
                  title: canSpeak ? l.speakInstead : l.speakSetUp,
                  note: canSpeak
                      ? null
                      : ai == null
                      ? l.speakNeedsProvider
                      : l.speakUnsupported(ai.name),
                  onTap: canSpeak ? talk : () => context.push('/ai'),
                ),
        ),
        const SizedBox(height: Gap.x13),
        TextField(
          controller: _text,
          focusNode: _field,
          minLines: 2,
          maxLines: 5,
          maxLength: 500,
          enabled: !busy && !recording,
          textCapitalization: TextCapitalization.sentences,
          style: context.text.titleMedium,
          decoration: InputDecoration(
            hintText: canSpeak ? l.typeHint : l.speakHint,
            hintMaxLines: 3,
            counterText: '',
            contentPadding: const EdgeInsets.symmetric(
              horizontal: Gap.x26,
              vertical: Gap.x18,
            ),
          ),
          onChanged: (_) => setState(() {
            _spoken = false;
            _nothingFound = false;
          }),
        ),
        if (_nothingFound)
          Padding(
            key: _note,
            padding: const EdgeInsets.fromLTRB(Gap.x18, Gap.x9, Gap.x18, 0),
            child: Semantics(
              liveRegion: true,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: Gap.x9,
                children: [
                  const Icon(AppIcons.warning, size: 21),
                  Expanded(
                    child: Text(l.noFoodInText, style: context.text.bodyMedium),
                  ),
                ],
              ),
            ),
          ),
        if (recording)
          Padding(
            padding: const EdgeInsets.only(top: Gap.x13),
            child: Center(
              child: TextButton(onPressed: _discard, child: Text(l.cancel)),
            ),
          )
        else if (_text.text.isEmpty && !busy) ...[
          const SizedBox(height: Gap.x18),
          Text(l.tryExample, style: context.text.bodySmall),
          const SizedBox(height: Gap.x4),
          Wrap(
            spacing: Gap.x7,
            children: [
              for (final e in [l.example1, l.example2, l.example3])
                ActionChip(
                  label: Text(e),
                  onPressed: () {
                    Feel.select();
                    setState(() {
                      _clearProblems();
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

/// Talking, as the hero of the page: one big yellow button. Its texts stay in
/// one place, so that nothing moves under the finger between start and stop.
class _Talk extends StatelessWidget {
  const _Talk({
    required this.step,
    required this.level,
    required this.heard,
    required this.passed,
    required this.provider,
    required this.onTap,
  });

  final _Step step;
  final ValueNotifier<double> level;
  final List<double> heard;
  final double passed;
  final String provider;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final recording = step == _Step.recording;
    final left = (maxRecording.inSeconds * (1 - passed)).ceil();
    final (title, note) = switch (step) {
      _Step.idle => (l.speakReady, l.speakReadyNote),
      _Step.recording => (l.secondsLeft(left), l.listening),
      _Step.transcribing => (l.writingDown, l.transcribing(provider)),
      _Step.analysing => (l.matching, l.analysing(provider)),
    };
    return Semantics(
      button: true,
      child: Sticker(
        color: Hue.yellow,
        padding: const EdgeInsets.fromLTRB(Gap.x18, Gap.x18, Gap.x18, Gap.x26),
        onTap: onTap,
        child: SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              ExcludeSemantics(
                child: _Ring(
                  step: step,
                  level: level,
                  heard: heard,
                  passed: passed,
                ),
              ),
              const SizedBox(height: Gap.x13),
              // A screen reader is told once that it listens, not every
              // second how much time is left.
              ExcludeSemantics(
                excluding: recording,
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: context.text.headlineSmall?.copyWith(
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
              const SizedBox(height: Gap.x4),
              Semantics(
                liveRegion: step != _Step.idle,
                child: Text(
                  note,
                  textAlign: TextAlign.center,
                  style: context.text.bodyMedium,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The microphone in a ring of marks, one for each half second that can be
/// recorded. A mark grows as loud as the voice was, and the dots that are left
/// are the time that is left.
class _Ring extends StatefulWidget {
  const _Ring({
    required this.step,
    required this.level,
    required this.heard,
    required this.passed,
  });

  static const parts = 58;

  final _Step step;
  final ValueNotifier<double> level;
  final List<double> heard;
  final double passed;

  @override
  State<_Ring> createState() => _RingState();
}

class _RingState extends State<_Ring> with SingleTickerProviderStateMixin {
  late final _wave = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );

  bool get _busy =>
      widget.step == _Step.transcribing || widget.step == _Step.analysing;

  void _run() => _busy && !MediaQuery.disableAnimationsOf(context)
      ? _wave.repeat()
      : _wave.stop();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _run();
  }

  @override
  void didUpdateWidget(_Ring old) {
    super.didUpdateWidget(old);
    if (old.step != widget.step) _run();
  }

  @override
  void dispose() {
    _wave.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final recording = widget.step == _Step.recording;
    final still = MediaQuery.disableAnimationsOf(context);
    final short = MediaQuery.sizeOf(context).height < 740;
    return SizedBox.square(
      dimension: short || context.largeText ? 168 : 190,
      child: CustomPaint(
        painter: _RingPainter(
          heard: widget.heard,
          passed: recording ? widget.passed : 0,
          level: widget.level,
          wave: _busy ? _wave : null,
        ),
        child: Center(
          child: ValueListenableBuilder(
            valueListenable: widget.level,
            builder: (_, v, child) => AnimatedContainer(
              duration: Motion.of(context, Motion.press),
              width: 96 + (recording && !still ? 12 * v : 0),
              height: 96 + (recording && !still ? 12 * v : 0),
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Hue.white,
                border: Border.fromBorderSide(hairline),
              ),
              child: child,
            ),
            child: Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Hue.carbon,
              ),
              child: AnimatedSwitcher(
                duration: Motion.of(context, Motion.quick),
                child: Icon(
                  recording ? AppIcons.stop : AppIcons.mic,
                  key: ValueKey(recording),
                  size: 35,
                  color: Hue.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.heard,
    required this.passed,
    required this.level,
    required this.wave,
  }) : super(repaint: Listenable.merge([level, wave]));

  final List<double> heard;
  final double passed;
  final ValueNotifier<double> level;

  /// Runs round the ring while the app is thinking.
  final Animation<double>? wave;

  @override
  void paint(Canvas canvas, Size size) {
    final brush = Paint()
      ..color = Hue.carbon
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    final centre = size.center(Offset.zero);
    const parts = _Ring.parts;
    final inner = size.width / 2 - 24, now = passed * parts;
    for (var i = 0; i < parts; i++) {
      final turn = 2 * math.pi * i / parts - math.pi / 2;
      final way = Offset(math.cos(turn), math.sin(turn));
      final double length;
      if (wave != null) {
        final behind = (wave!.value - i / parts) % 1;
        length = 18 * math.pow(1 - behind, 3).toDouble();
      } else if (now > 0 && i <= now) {
        final v = i + 1 > now ? math.max(heard[i], level.value) : heard[i];
        length = 5 + 17 * v;
      } else {
        length = 0;
      }
      canvas.drawLine(
        centre + way * inner,
        centre + way * (inner + math.max(length, 0.01)),
        brush,
      );
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) => true;
}

/// Speaking as a small row, while typing or a problem has the page.
class _TalkRow extends StatelessWidget {
  const _TalkRow({
    required this.title,
    required this.note,
    required this.onTap,
  });

  final String title;
  final String? note;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: Sticker(
      color: Hue.yellow,
      padding: const EdgeInsets.symmetric(
        horizontal: Gap.x18,
        vertical: Gap.x18,
      ),
      onTap: onTap,
      child: Row(
        spacing: Gap.x13,
        children: [
          const Icon(AppIcons.mic),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.text.titleMedium),
                if (note != null)
                  Text(
                    note!,
                    style: context.text.bodySmall?.copyWith(
                      color: Hue.obsidian,
                    ),
                  ),
              ],
            ),
          ),
          const Icon(AppIcons.chevronRight, size: 18),
        ],
      ),
    ),
  );
}
