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
import '../../widgets/pill_label.dart';
import '../../widgets/signed_line.dart';
import '../../widgets/surfaces.dart';
import '../../widgets/two_pills.dart';
import 'ai_failure.dart';
import 'analyser.dart';
import 'quiet.dart';
import '../../widgets/grow.dart';

/// The longest recording Sarvam accepts in one request.
const maxRecording = Duration(seconds: 29);

/// Log a meal by speaking or typing.
class SpeakScreen extends ConsumerStatefulWidget {
  const SpeakScreen({required this.slot, super.key});

  final MealSlot slot;

  @override
  ConsumerState<SpeakScreen> createState() => _SpeakScreenState();
}

enum _Step { idle, starting, recording, transcribing, analysing }

/// Why there is no recording.
enum _MicTrouble { denied, failed, lost, left, nobody }

/// The words as they were left, for undo.
typedef _Left = ({String text, String typed, bool spoken, Set<String> sentTo});

class _SpeakScreenState extends ConsumerState<SpeakScreen> {
  final _text = TextEditingController();
  AudioRecorder? _mic;
  final _clock = Stopwatch();
  final _level = ValueNotifier<double>(0);
  StreamSubscription<Amplitude>? _levels;
  Timer? _tick;
  _Step _step = _Step.idle;

  /// The words typed by hand. A new recording is added to them, and takes the
  /// place of an older one.
  String _typed = '';
  bool _spoken = false;

  /// Matched on this phone, although there is an AI provider.
  bool _local = false;
  Object? _error;

  /// Whether [_error] came before there were words.
  bool _unheard = false;
  _MicTrouble? _micTrouble;
  bool _nothingFound = false;

  /// Who got the recording or the words.
  Set<String> _sentTo = const {};

  /// Who the last problem came from.
  String _failedBy = '';

  /// What failed last, and how many times in a row.
  Object? _failing;
  int _tries = 0;

  /// The words became a meal.
  bool _settled = false;

  late final AppLifecycleListener _life;

  /// Keeps the field and its keyboard when the main button comes or goes.
  final _page = GlobalKey();
  final _note = GlobalKey();

  /// How loud each part of the recording was, for the ring.
  final _heard = List<double>.filled(_Ring.parts, 0);
  final _field = FocusNode();
  bool _opened = false, _restored = false;

  /// The page listens by itself once, when it opens.
  bool _offered = false;
  final _quiet = QuietJudge();

  @override
  void initState() {
    super.initState();
    _life = AppLifecycleListener(onHide: _hidden);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_restored) return;
    _restored = true;
    if (GoRouterState.of(context).extra case final _Left left) {
      _text.text = left.text;
      _typed = left.typed;
      _spoken = left.spoken;
      _sentTo = left.sentTo;
      _offered = true;
    }
  }

  @override
  void dispose() {
    _life.dispose();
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
    _unheard = false;
    _micTrouble = null;
    _nothingFound = false;
  }

  /// The part of the longest recording that has passed, from 0 to 1.
  double get _passed =>
      _clock.elapsedMicroseconds / maxRecording.inMicroseconds;

  void _count(Object? action) {
    _tries = action != null && action == _failing ? _tries + 1 : 1;
    _failing = action;
  }

  /// Leaving never asks. The way back is in the message.
  void _leave() {
    final text = _text.text.trim();
    // An example is one tap away.
    if (_settled || text.isEmpty || _typed.trim().isEmpty && !_spoken) return;
    final router = GoRouter.of(context), l = context.l;
    final page = '/speak?slot=${widget.slot.name}';
    final _Left left = (
      text: text,
      typed: _typed,
      spoken: _spoken,
      sentTo: _sentTo,
    );
    // This page is on its way out, maybe in the middle of a build.
    final navigator = Navigator.of(context);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!navigator.mounted) return;
      showMessage(
        navigator.context,
        l.mealNotSaved,
        action: MessageAction(
          label: l.undo,
          onPressed: () => router.push(page, extra: left),
        ),
      );
    });
  }

  /// Nobody sees that the app listens, so it stops. Nothing of it is sent.
  void _hidden() {
    if (_step != _Step.recording) return;
    _silence();
    _mic?.cancel().ignore();
    _endMic(_MicTrouble.left);
  }

  bool get _away => switch (WidgetsBinding.instance.lifecycleState) {
    AppLifecycleState.hidden || AppLifecycleState.paused => true,
    _ => false,
  };

  void _endMic(_MicTrouble trouble) {
    if (!mounted) return;
    setState(() {
      _count(trouble == _MicTrouble.left ? null : _Step.recording);
      _step = _Step.idle;
      _micTrouble = trouble;
    });
    showTop(context);
  }

  /// Remembers whether the keyboard or the microphone comes first next time.
  void _remember({required bool types}) {
    if (ref.read(settingsProvider).typesMeals == types) return;
    ref
        .read(settingsProvider.notifier)
        .change((s) => s.copyWith(typesMeals: types))
        .ignore();
  }

  /// Listens as soon as the page is there. Never with a screen reader, whose
  /// own voice it would hear.
  void _offer(ActiveAi ear) {
    if (_offered) return;
    _offered = true;
    if (MediaQuery.accessibleNavigationOf(context)) return;
    if (ref.read(settingsProvider).typesMeals) return _openKeyboard();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !(ModalRoute.isCurrentOf(context) ?? true)) return;
      if (_text.text.isEmpty) unawaited(_start(ear));
    });
  }

  Future<void> _start(ActiveAi ai) async {
    if (_step != _Step.idle) return;
    _quiet.reset();
    _field.unfocus();
    _clock.reset();
    _heard.fillRange(0, _Ring.parts, 0);
    setState(() {
      _clearProblems();
      _local = false;
      _step = _Step.starting;
    });
    showTop(context);
    final recorder = _mic ??= AudioRecorder();
    try {
      if (!await recorder.hasPermission()) {
        // Not the same card again each time the page opens.
        if (mounted) _remember(types: true);
        return _endMic(_MicTrouble.denied);
      }
      final dir = await getTemporaryDirectory();
      if (!mounted) return;
      if (_away) return _endMic(_MicTrouble.left);
      await recorder.start(
        const RecordConfig(
          encoder: AudioEncoder.wav,
          sampleRate: 16000,
          numChannels: 1,
        ),
        path: p.join(dir.path, 'meal.wav'),
      );
    } on Object {
      return _endMic(_MicTrouble.failed);
    }
    if (!mounted) return;
    if (_away) {
      recorder.cancel().ignore();
      return _endMic(_MicTrouble.left);
    }
    Feel.listen();
    _levels = recorder
        .onAmplitudeChanged(QuietJudge.every)
        // Speech is roughly between -45 dB and -5 dB.
        .listen((a) {
          final v = ((a.current + 45) / 40).clamp(0.0, 1.0);
          final at = (_passed * _Ring.parts).floor().clamp(0, _Ring.parts - 1);
          _heard[at] = math.max(_heard[at], v);
          _level.value = v;
          if (_step != _Step.recording) return;
          switch (_quiet.hear(a.current)) {
            case Listening.goOn:
              break;
            case Listening.done:
              unawaited(_stop(ai));
            case Listening.nobody:
              _nobodySpoke();
          }
        });
    _clock.start();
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
  }

  /// Throws the recording away, for the keyboard.
  void _type() {
    _silence();
    Feel.heard();
    _remember(types: true);
    setState(() => _step = _Step.idle);
    _mic?.cancel().ignore();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _field.requestFocus();
    });
  }

  /// Nothing to send.
  void _nobodySpoke() {
    _silence();
    Feel.heard();
    _mic?.cancel().ignore();
    _endMic(_MicTrouble.nobody);
  }

  Future<void> _stop(ActiveAi ai) async {
    if (_step != _Step.recording) return;
    _silence();
    Feel.heard();
    setState(() => _step = _Step.transcribing);
    try {
      final path = await _mic!.stop();
      if (path == null) return _endMic(_MicTrouble.lost);
      final file = File(path);
      // The recording is never kept, whatever happens next.
      final wav = await file.readAsBytes().whenComplete(file.delete);
      if (!mounted) return;
      final dishes = await ref.read(foodsProvider).dishes();
      _sentTo = {..._sentTo, ai.name};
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
            cost: speechCost(
              ai.setup.vendor,
              ai.setup.models[AiJob.speech]!,
              _clock.elapsed,
            ),
          );
      if (!mounted || leftPage(this)) return;
      _text.text = [
        if (_typed.trim().isNotEmpty) _typed.trim(),
        r.value,
      ].join(', ');
      _spoken = true;
      _remember(types: false);
      await _analyse(await ref.read(jobAiProvider(AiJob.text).future));
    } on AiException catch (e) {
      _failedBy = ai.name;
      _fail(e, _Step.recording);
    } on Object {
      _endMic(_MicTrouble.lost);
    }
  }

  void _fail(Object error, Object action) {
    if (!mounted) return;
    Feel.stop();
    setState(() {
      _count(action);
      _step = _Step.idle;
      _error = error;
      _unheard = action == _Step.recording;
    });
    showTop(context);
  }

  Future<void> _analyse(ActiveAi? ai) async {
    final text = _text.text.trim();
    if (text.isEmpty) return;
    if (!_spoken && _typed.trim().isNotEmpty) _remember(types: true);
    _field.unfocus();
    setState(() {
      _step = _Step.analysing;
      _local = ai == null;
      if (ai != null) _sentTo = {..._sentTo, ai.name};
      _clearProblems();
    });
    final analyser = ref.read(analyserProvider);
    final day = ref.read(selectedDayProvider);
    try {
      final draft = ai == null
          ? await analyser.offlineText(text, day, widget.slot)
          : await analyser.aiText(
              ai,
              await ref.read(jobAiProvider(AiJob.textDecision).future),
              text,
              day,
              widget.slot,
              spoken: _spoken,
            );
      if (!mounted || leftPage(this)) return;
      if (draft.items.isEmpty) {
        Feel.stop();
        setState(() {
          _step = _Step.idle;
          _nothingFound = true;
          _failing = null;
        });
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final note = _note.currentContext;
          if (note != null) Scrollable.ensureVisible(note, alignment: 1);
        });
        return;
      }
      _settled = true;
      Feel.found();
      context.pushReplacement(
        '/review',
        extra: draft.copyWith(sentTo: {..._sentTo, ...draft.sentTo}),
      );
    } on Object catch (e) {
      _failedBy = ai?.name ?? '';
      _fail(e, (text, ai?.name));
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
    final hearing = ref.watch(jobAiProvider(AiJob.speech));
    final again =
        ref.watch(agreeAgainProvider(AiJob.speech)) ??
        ref.watch(agreeAgainProvider(AiJob.text));
    // One provider writes down what is said, maybe another finds the foods.
    final ear = hearing.value;
    final ai = ref.watch(jobAiProvider(AiJob.text)).value;
    final judge = ref.watch(jobAiProvider(AiJob.textDecision)).value;
    // Known before the provider is ready, so that the page never jumps.
    final canSpeak =
        ref.watch(
          settingsProvider.select((s) => s.engine[AiJob.speech] != null),
        ) &&
        (hearing.isLoading || ear != null);
    final busy = _step == _Step.transcribing || _step == _Step.analysing;
    final recording = _step == _Step.recording;
    final live = recording || _step == _Step.starting;
    final empty = _text.text.trim().isEmpty;
    void talk() {
      if (ear != null) recording ? _stop(ear) : _start(ear);
    }

    final problem = _problem(ai, talk, empty: empty);
    // The hero makes room for the keyboard and for a problem.
    final small =
        !live &&
        !(busy && canSpeak) &&
        (!canSpeak ||
            problem != null ||
            MediaQuery.viewInsetsOf(context).bottom > 0);
    if (!canSpeak) _openKeyboard();
    if (ear != null) _offer(ear);
    final add = _typed.trim().isNotEmpty;

    return PopScope(
      onPopInvokedWithResult: (didPop, _) => didPop ? _leave() : null,
      child: AppPage(
        title: l.speakTitle,
        note: ai == null && (ear == null || !empty) || _local && busy
            ? l.staysOnPhone
            : l.textGoesTo(
                l.names({
                  if (empty || live) ?ear?.name,
                  ?ai?.name,
                  if (ai != null) ?judge?.name,
                }),
              ),
        action: live
            ? TwoPills(
                FilledButton(
                  onPressed: recording ? talk : null,
                  child: Text(l.done),
                ),
                OutlinedButton(
                  onPressed: recording ? _type : null,
                  child: PillLabel(AppIcons.keyboard, l.typeInstead),
                ),
              )
            // The card holds the ways on.
            : problem != null
            ? null
            : FilledButton(
                onPressed: busy || empty ? null : () => _analyse(ai),
                child: BusyLabel(l.findFoods, busy: busy),
              ),
        body: PageBody(
          key: _page,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    bottom: problem == null ? 0 : Gap.x13,
                  ),
                  child: problem,
                ),
                Grow(
                  child: !small
                      ? _Talk(
                          step: _step,
                          level: _level,
                          heard: _heard,
                          passed: _passed,
                          title: add ? l.speakMore : l.speakReady,
                          finding: _local
                              ? l.quickMatchLooking
                              : l.analysing(ai?.name ?? ''),
                          provider: ear?.name ?? '',
                          onTap: busy || ear == null ? null : talk,
                        )
                      : _unheard || _micTrouble != null
                      ? const SizedBox(width: double.infinity)
                      : _TalkRow(
                          title: !canSpeak
                              ? l.speakSetUp
                              : add
                              ? l.speakMore
                              : l.speakInstead,
                          note: canSpeak
                              ? null
                              : again != null
                              ? l.agreeAgain(again.name)
                              : ai == null
                              ? l.speakNeedsProvider
                              : l.speakNotSet,
                          onTap: canSpeak
                              ? talk
                              : () => context.push(again?.path ?? '/engine'),
                        ),
                ),
              ],
            ),
            // While the app listens, only words that will stay are shown.
            if (add || !live && _step != _Step.transcribing) ...[
              const SizedBox(height: Gap.x13),
              TextField(
                controller: _text,
                focusNode: _field,
                minLines: 2,
                maxLines: 5,
                maxLength: 500,
                enabled: !busy && !live,
                textCapitalization: TextCapitalization.sentences,
                style: context.text.titleMedium,
                decoration: InputDecoration(
                  hintText: canSpeak ? l.typeHint : l.speakHint,
                  hintMaxLines: 5,
                  counterText: '',
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: Gap.x26,
                    vertical: Gap.x18,
                  ),
                ),
                onChanged: (v) => setState(() {
                  _typed = v;
                  _spoken = false;
                  // Changed words still hold what was sent.
                  if (v.trim().isEmpty) _sentTo = {};
                  // They are all about the words before.
                  _clearProblems();
                  _failing = null;
                }),
              ),
            ],
            if (_nothingFound)
              Padding(
                key: _note,
                padding: const EdgeInsets.fromLTRB(Gap.x18, Gap.x9, Gap.x18, 0),
                child: Semantics(
                  liveRegion: true,
                  child: SignedLine(AppIcons.warning, l.noFoodInText),
                ),
              ),
            if (_text.text.isEmpty && !busy && !live) ...[
              const SizedBox(height: Gap.x18),
              Text(l.tryExample, style: context.text.bodySmall),
              const SizedBox(height: Gap.x4),
              Wrap(
                spacing: Gap.x7,
                // Otherwise the touch areas around the chips keep them apart.
                runSpacing: context.largeText ? Gap.x7 : 0,
                children: [
                  for (final e in [l.example1, l.example2, l.example3])
                    ActionChip(
                      label: Text(e),
                      onPressed: () {
                        Feel.select();
                        setState(() {
                          _clearProblems();
                          _spoken = false;
                          _typed = '';
                          _text.text = e;
                          _failing = null;
                        });
                      },
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget? _problem(ActiveAi? ai, VoidCallback talk, {required bool empty}) {
    final l = context.l;
    final find = (
      icon: AppIcons.search,
      label: l.findFoods,
      onTap: () => unawaited(_analyse(ai)),
    );
    if (_error case final error?) {
      return AiFailure(
        error: error,
        provider: _failedBy,
        tries: _tries,
        onSettled: () => mounted ? setState(_clearProblems) : null,
        instead: empty || ai == null || _local
            ? null
            : error is AiException && error.kind == AiErrorKind.noSpeech
            ? find
            : (
                icon: AppIcons.phone,
                label: l.workOffline,
                onTap: () => unawaited(_analyse(null)),
              ),
        retryLabel: _unheard ? l.speakAgain : null,
        onRetry: _unheard ? talk : () => _analyse(_local ? null : ai),
      );
    }
    final trouble = _micTrouble;
    if (trouble == null) return null;
    return ProblemCard(
      title: switch (trouble) {
        _MicTrouble.denied => l.noMicrophone,
        _MicTrouble.failed => l.micFailedTitle,
        _MicTrouble.lost => l.failedOther,
        _MicTrouble.left => l.micLeftTitle,
        _MicTrouble.nobody => l.failedSpeech,
      },
      text: l.again(_tries, switch (trouble) {
        _MicTrouble.denied => l.micDenied,
        _MicTrouble.failed => l.micFailed,
        _MicTrouble.lost => l.recordingLost,
        _MicTrouble.left => l.micLeft,
        _MicTrouble.nobody => l.errorNoSpeech,
      }),
      steps: [
        if (!empty) find,
        if (trouble == _MicTrouble.denied)
          phoneSettingsStep(context, () => setState(_clearProblems)),
        (
          icon: AppIcons.mic,
          label: trouble == _MicTrouble.left || trouble == _MicTrouble.nobody
              ? l.speakAgain
              : l.tryAgain,
          onTap: talk,
        ),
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
    required this.title,
    required this.finding,
    required this.provider,
    required this.onTap,
  });

  final _Step step;
  final ValueNotifier<double> level;
  final List<double> heard;
  final double passed;

  /// Before it listens.
  final String title;

  /// Who is looking for the foods.
  final String finding;
  final String provider;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final recording = step == _Step.recording;
    final left = (maxRecording.inSeconds * (1 - passed)).ceil();
    final (title, note) = switch (step) {
      _Step.idle => (this.title, l.speakReadyNote),
      _Step.starting => (l.micStarting, l.micStartingNote),
      _Step.recording => (l.secondsLeft(left), l.listeningStops),
      _Step.transcribing => (l.writingDown, l.transcribing(provider)),
      _Step.analysing => (l.matching, finding),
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
    final live = recording || widget.step == _Step.starting;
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
                  live ? AppIcons.stop : AppIcons.mic,
                  key: ValueKey(live),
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
