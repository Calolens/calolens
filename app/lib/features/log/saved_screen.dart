import 'package:ai_core/ai_core.dart';

import 'dart:async';
import 'dart:math' as math;

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/surfaces.dart';
import '../photos/meal_photo.dart';
import 'summary.dart';
import '../../widgets/pill_label.dart';
import '../../widgets/grow.dart';

/// Shown after saving: the meal's number, what is left of the day and a short
/// summary.
class SavedScreen extends ConsumerStatefulWidget {
  const SavedScreen(this.mealId, {super.key});

  final String mealId;

  @override
  ConsumerState<SavedScreen> createState() => _SavedScreenState();
}

enum _Voice { off, preparing, playing }

class _SavedScreenState extends ConsumerState<SavedScreen> {
  AudioPlayer? _player;
  StreamSubscription<void>? _ended;
  Meal? _meal;
  MealSummary? _summary;
  var _voice = _Voice.off;
  Object? _voiceError;

  /// How often each failed in a row.
  int _noSummary = 0, _noVoice = 0;

  /// The page has arrived. Flutter shows a still picture of it until then, so
  /// the confetti and the numbers wait.
  bool _arrived = false;
  Animation<double>? _entry;

  final _voiceProblem = GlobalKey();
  bool _gone = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _entry = ModalRoute.of(context)?.animation?..addStatusListener(_enter);
      _enter(_entry?.status ?? AnimationStatus.completed);
      _load();
    });
  }

  void _enter(AnimationStatus s) {
    if (!s.isCompleted || _arrived) return;
    setState(() => _arrived = true);
    // Together with the confetti, which stays away for less motion.
    if (!MediaQuery.disableAnimationsOf(context)) Feel.cheer();
  }

  Future<void> _load() async {
    final meal = await ref.read(diaryProvider).meal(widget.mealId);
    if (!mounted) return;
    if (meal == null) return context.go('/');
    setState(() => _meal = meal);
    await _write();
  }

  Future<void> _write() async {
    setState(() => _summary = null);
    final s = await ref.read(summariesProvider).write(context.l, _meal!);
    if (!mounted) return;
    setState(() {
      _summary = s;
      _noSummary = s.error == null ? 0 : _noSummary + 1;
    });
  }

  /// The page has no way to take the meal back, so the message does.
  void _left() {
    if (_gone || _meal == null) return;
    _gone = true;
    final navigator = Navigator.of(context), l = context.l;
    final diary = ref.read(diaryProvider);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!navigator.mounted) return;
      showMessage(
        navigator.context,
        l.savedTitle,
        action: MessageAction(
          label: l.undo,
          onPressed: () => diary.delete(widget.mealId),
        ),
      );
    });
  }

  @override
  void dispose() {
    _entry?.removeStatusListener(_enter);
    _ended?.cancel();
    _player?.dispose();
    super.dispose();
  }

  Future<void> _speak() async {
    if (_voice == _Voice.playing) {
      await _player?.stop();
      if (mounted) setState(() => _voice = _Voice.off);
      return;
    }
    setState(() {
      _voice = _Voice.preparing;
      _voiceError = null;
    });
    var next = _Voice.off;
    try {
      final wav = await ref
          .read(summariesProvider)
          .speak(_summary!.text, byAi: _summary!.byAi);
      if (wav != null && mounted) {
        final player = _player ??= AudioPlayer();
        _ended ??= player.onPlayerComplete.listen((_) {
          if (mounted) setState(() => _voice = _Voice.off);
        });
        await player.play(BytesSource(wav, mimeType: 'audio/wav'));
        next = _Voice.playing;
        _noVoice = 0;
      }
    } on Exception catch (e) {
      _noVoice++;
      if (mounted) setState(() => _voiceError = e);
    }
    if (!mounted) return;
    setState(() => _voice = next);
    if (_voiceError != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final card = _voiceProblem.currentContext;
        if (card == null) return;
        Scrollable.ensureVisible(
          card,
          duration: Motion.of(card, Motion.move),
          curve: Motion.curve,
          alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
        ).ignore();
      });
    }
  }

  /// Says why it failed. The next step is the settings when only they can help,
  /// and then it is tried again by itself.
  Widget _problem(Object error, String text, VoidCallback again) {
    final l = context.l, setup = needsAiSettings(error);
    return Semantics(
      liveRegion: true,
      child: AskBox.problem(
        text,
        actions: [
          FilledButton(
            onPressed: () async {
              if (setup) await context.push('/engine');
              if (mounted) again();
            },
            child: Text(setup ? l.openAiSettings : l.tryAgain),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, meal = _meal;
    final goal = meal == null
        ? null
        : ref.watch(goalProvider(DateUtils.dateOnly(meal.row.loggedAt))).value;
    final hide = ref.watch(settingsProvider.select((s) => s.hideNumbers));
    final total = _arrived && meal != null ? meal.total : Nutrients.zero;
    final names = [for (final e in meal?.entries ?? const []) l.entry(e)];
    // Some names hold commas themselves: "Rice, white, cooked".
    final foods = names.join(names.any((n) => n.contains(',')) ? '; ' : ', ');
    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) _left();
      },
      child: Scaffold(
        body: SafeArea(
          child: PageBody(
            top: Gap.x18,
            children: [
              // One piece, so that nothing starts again when it is scrolled back.
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const ExcludeSemantics(
                    child: Center(child: PlusMark(Mark.check, size: Gap.x70)),
                  ),
                  const SizedBox(height: Gap.x18),
                  MergeSemantics(
                    child: Column(
                      children: [
                        if (hide)
                          _Confetti(
                            on: _arrived,
                            child: Semantics(
                              header: true,
                              child: Display(l.savedTitle),
                            ),
                          )
                        else ...[
                          Semantics(
                            header: true,
                            child: Text(
                              l.savedTitle,
                              textAlign: TextAlign.center,
                              style: context.text.headlineSmall,
                            ),
                          ),
                          const SizedBox(height: Gap.x9),
                          _Confetti(
                            on: _arrived,
                            // From 0, so that the number counts up once it is loaded.
                            child: Display.number(total.kcal, format: fmt),
                          ),
                        ],
                        const SizedBox(height: Gap.x11),
                        Text(
                          hide || foods.isEmpty ? foods : l.kcalFrom(foods),
                          textAlign: TextAlign.center,
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                          style: context.text.titleMedium,
                        ),
                      ],
                    ),
                  ),
                  if (!hide) ...[
                    const SizedBox(height: Gap.x26),
                    MacroRow(
                      total,
                      goal: goal == null
                          ? null
                          : (goal.protein, goal.carbs, goal.fat),
                    ),
                    ExtrasLine(total),
                    if (meal != null) _DayLeft(meal.row.loggedAt),
                  ],
                  if (meal != null) ..._words(context),
                  if (meal?.row.photoPath != null)
                    Padding(
                      padding: const EdgeInsets.only(top: Gap.x26),
                      child: RowTile(
                        leading: MealThumb(meal!.row.photoPath!),
                        title: l.photoKept,
                        note: l.photoKeptNote,
                        onTap: () => context.push('/photos'),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
        bottomNavigationBar: BottomAction(
          child: FilledButton(
            onPressed: () {
              _left();
              context.go('/');
            },
            child: Text(l.done),
          ),
        ),
      ),
    );
  }

  /// What the provider wrote. The app's own summary only repeats the numbers
  /// above, so it is read aloud but not shown.
  List<Widget> _words(BuildContext context) {
    final l = context.l, s = _summary;
    final writer = ref.watch(jobAiProvider(AiJob.summary)).value;
    final reader = ref.watch(jobAiProvider(AiJob.voice)).value;
    final writes =
        writer != null &&
        ref.watch(settingsProvider.select((s) => s.aiSummaries));
    return [
      if (writes) ...[
        const SizedBox(height: Gap.x42),
        Grow(
          child: s?.error != null
              ? _problem(
                  s!.error!,
                  l.again(
                    _noSummary,
                    l.noSummary(l.aiError(s.error!, writer.name)),
                  ),
                  _write,
                )
              : PaperCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: Gap.x13,
                    children: [
                      if (s == null) ...[
                        Text(l.writingSummary, style: context.text.bodySmall),
                        const TextShimmer(),
                      ] else ...[
                        SelectableText(s.text, style: context.text.bodyLarge),
                        Text(
                          l.writtenBy(writer.name),
                          style: context.text.bodySmall,
                        ),
                      ],
                    ],
                  ),
                ),
        ),
      ],
      if (reader != null &&
          s != null &&
          ref.read(summariesProvider).voiceLanguage(byAi: s.byAi) != null) ...[
        const SizedBox(height: Gap.x18),
        if (_voiceError != null)
          Padding(
            key: _voiceProblem,
            padding: const EdgeInsets.only(bottom: Gap.x18),
            child: _problem(
              _voiceError!,
              l.again(_noVoice, l.aiError(_voiceError!, reader.name)),
              _speak,
            ),
          )
        else
          OutlinedButton(
            onPressed: _voice == _Voice.preparing ? null : _speak,
            child: PillLabel(
              _voice == _Voice.playing ? AppIcons.stop : AppIcons.speaker,
              switch (_voice) {
                _Voice.off => l.readAloud,
                _Voice.preparing => l.preparingVoice,
                _Voice.playing => l.stopReading,
              },
            ),
          ),
      ],
    ];
  }
}

/// How full the day is with this meal in it. Nothing without a goal.
class _DayLeft extends ConsumerWidget {
  const _DayLeft(this.at);

  final DateTime at;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, day = DateTime(at.year, at.month, at.day);
    final goal = ref.watch(goalProvider(day)).value;
    final meals = ref.watch(dayMealsProvider(day)).value;
    if (goal == null || meals == null) return const SizedBox.shrink();
    final eaten = sumNutrients(meals.map((m) => m.total)).kcal;
    final left = goal.kcal - eaten, today = l.day(day) == l.today;
    return Padding(
      padding: const EdgeInsets.only(top: Gap.x42),
      child: MergeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Gap.x9,
          children: [
            Bar(value: eaten / goal.kcal),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: Gap.x13,
              children: [
                Text(
                  left < 0
                      ? l.kcalOver(fmt(-left))
                      : today
                      ? l.leftToday(fmt(left))
                      : l.kcalLeft(fmt(left)),
                  style: context.text.titleMedium,
                ),
                Text(
                  l.goalOf(fmt(goal.kcal)),
                  style: context.text.titleMedium?.copyWith(color: Hue.ash),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Paper pieces that fall once and come to rest above and below the number.
/// None when the phone asks for less motion.
class _Confetti extends StatelessWidget {
  const _Confetti({required this.on, required this.child});

  final bool on;
  final Widget child;

  /// Where a piece lands (-1 to 1), its width and height, colour and turn.
  static const _pieces = [
    (-0.94, -0.9, 31.0, 13.0, Hue.pink, -24.0),
    (0.72, -1.0, 26.0, 26.0, Hue.yellow, 0.0),
    (-0.5, 0.96, 18.0, 18.0, Hue.blue, 0.0),
    (0.42, -0.92, 13.0, 13.0, Hue.pink, 0.0),
    (-0.66, -1.0, 18.0, 18.0, Hue.blue, 0.0),
    (0.9, 0.98, 31.0, 13.0, Hue.pink, 18.0),
    (-0.92, 1.0, 26.0, 26.0, Hue.yellow, 0.0),
    (0.98, -0.84, 13.0, 13.0, Hue.blue, 0.0),
    (0.52, 0.9, 13.0, 13.0, Hue.yellow, 0.0),
    (0.04, 1.0, 31.0, 13.0, Hue.blue, -12.0),
  ];

  @override
  Widget build(BuildContext context) => Stack(
    clipBehavior: Clip.none,
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(vertical: Gap.x31),
        child: child,
      ),
      if (on && !MediaQuery.disableAnimationsOf(context))
        Positioned.fill(
          child: IgnorePointer(
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: Motion.count,
              builder: (_, t, _) => Stack(
                clipBehavior: Clip.none,
                children: [
                  for (final (i, piece) in _pieces.indexed)
                    _piece(context, piece, ((t - 0.04 * i) / (1 - 0.04 * i))),
                ],
              ),
            ),
          ),
        ),
    ],
  );

  /// [t] is how far it has fallen. All start above the page.
  Widget _piece(
    BuildContext context,
    (double, double, double, double, Color, double) piece,
    double t,
  ) {
    final (x, y, width, height, color, turn) = piece;
    final left = 1 - Motion.curve.transform(t.clamp(0, 1));
    return Align(
      alignment: Alignment(x, y),
      child: Transform.translate(
        offset: Offset(0, -left * MediaQuery.sizeOf(context).height / 2),
        child: Transform.rotate(
          angle: (turn + 180 * left) * math.pi / 180,
          child: Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              color: color,
              borderRadius: Radii.button,
              border: const Border.fromBorderSide(hairline),
            ),
          ),
        ),
      ),
    );
  }
}
