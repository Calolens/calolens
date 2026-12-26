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
import '../../widgets/surfaces.dart';
import 'summary.dart';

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

  /// The page has arrived. Flutter shows a still picture of it until then, so
  /// the confetti and the numbers wait.
  bool _arrived = false;
  Animation<double>? _entry;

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
    if (s.isCompleted && !_arrived) setState(() => _arrived = true);
  }

  Future<void> _load() async {
    final meal = await ref.read(diaryProvider).meal(widget.mealId);
    if (!mounted) return;
    if (meal == null) return context.go('/');
    setState(() => _meal = meal);
    final s = await ref.read(summariesProvider).write(context.l, meal);
    if (mounted) setState(() => _summary = s);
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
      }
    } on Exception catch (e) {
      if (mounted) setState(() => _voiceError = e);
    }
    if (mounted) setState(() => _voice = next);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, meal = _meal;
    final hide = ref.watch(settingsProvider.select((s) => s.hideNumbers));
    final total = _arrived && meal != null ? meal.total : Nutrients.zero;
    final names = [for (final e in meal?.entries ?? const []) e.foodName];
    // Some names hold commas themselves: "Rice, white, cooked".
    final foods = names.join(names.any((n) => n.contains(',')) ? '; ' : ', ');
    return Scaffold(
      body: SafeArea(
        child: PageBody(
          top: Gap.x18,
          children: [
            _Celebration(on: _arrived),
            const SizedBox(height: Gap.x13),
            MergeSemantics(
              child: Column(
                children: [
                  Semantics(
                    header: true,
                    child: hide
                        ? Display(l.savedTitle)
                        : Text(
                            l.savedTitle,
                            textAlign: TextAlign.center,
                            style: context.text.headlineSmall,
                          ),
                  ),
                  if (!hide) ...[
                    const SizedBox(height: Gap.x18),
                    // From 0, so that the number counts up once it is loaded.
                    Display.number(total.kcal, format: fmt),
                  ],
                  const SizedBox(height: Gap.x13),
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
              MacroRow(total),
              if (meal != null) _DayLeft(meal.row.loggedAt),
            ],
            if (meal != null) ..._words(context),
          ],
        ),
      ),
      bottomNavigationBar: BottomAction(
        child: FilledButton(
          onPressed: () => context.go('/'),
          child: Text(l.done),
        ),
      ),
    );
  }

  /// What the provider wrote. The app's own summary only repeats the numbers
  /// above, so it is read aloud but not shown.
  List<Widget> _words(BuildContext context) {
    final l = context.l, s = _summary;
    final ai = ref.watch(activeAiProvider).value;
    if (ai == null) return const [];
    final writes = ref.watch(settingsProvider.select((s) => s.aiSummaries));
    final canSpeak = ai.provider.speaker != null;
    return [
      if (writes && (s == null || s.byAi || s.error != null)) ...[
        const SizedBox(height: Gap.x26),
        AnimatedSize(
          duration: Motion.of(context, Motion.move),
          curve: Motion.curve,
          alignment: Alignment.topCenter,
          child: s?.error != null
              ? AskBox.problem(l.noSummary(l.aiError(s!.error!, ai.name)))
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
                          l.writtenBy(ai.name),
                          style: context.text.bodySmall,
                        ),
                      ],
                    ],
                  ),
                ),
        ),
      ],
      if (canSpeak && s != null) ...[
        const SizedBox(height: Gap.x18),
        OutlinedButton.icon(
          onPressed: _voice == _Voice.preparing ? null : _speak,
          icon: Icon(
            _voice == _Voice.playing ? AppIcons.stop : AppIcons.speaker,
          ),
          label: Text(switch (_voice) {
            _Voice.off => l.readAloud,
            _Voice.preparing => l.preparingVoice,
            _Voice.playing => l.stopReading,
          }),
        ),
      ],
      if (_voiceError != null) ...[
        const SizedBox(height: Gap.x13),
        AskBox.problem(l.aiError(_voiceError!, ai.name)),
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
      padding: const EdgeInsets.only(top: Gap.x26),
      child: MergeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Gap.x9,
          children: [
            Bar(value: eaten / goal.kcal),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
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

/// A check with paper pieces that fly out from behind it, once, and stay.
class _Celebration extends StatelessWidget {
  const _Celebration({required this.on});

  final bool on;

  /// Where a piece lands (-1 to 1), its width and height, colour and turn.
  static const _pieces = [
    (-0.92, -0.1, 31.0, 31.0, Hue.pink, 0.0),
    (-0.62, -0.85, 35.0, 13.0, Hue.yellow, -24.0),
    (-0.55, 0.75, 18.0, 18.0, Hue.blue, 0.0),
    (-0.36, -0.3, 13.0, 13.0, Hue.pink, 0.0),
    (-0.17, -1.0, 18.0, 18.0, Hue.blue, 0.0),
    (0.32, 0.5, 13.0, 13.0, Hue.yellow, 0.0),
    (0.4, -0.75, 26.0, 26.0, Hue.yellow, 0.0),
    (0.66, 0.85, 35.0, 13.0, Hue.pink, 18.0),
    (0.72, -0.15, 13.0, 13.0, Hue.blue, 0.0),
    (0.98, -0.7, 35.0, 13.0, Hue.blue, 38.0),
  ];

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox(
      height: Gap.x105,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: on ? 1 : 0),
        duration: Motion.of(context, Motion.count),
        builder: (_, t, _) {
          double at(double from, Curve c) =>
              c.transform(((t - from) / (1 - from)).clamp(0, 1));
          return Stack(
            children: [
              for (final (i, (x, y, w, h, color, turn)) in _pieces.indexed)
                Align(
                  alignment:
                      Alignment(x, y) * at(0.03 * i, Curves.easeOutCubic),
                  child: Transform.rotate(
                    angle: turn * math.pi / 180,
                    child: Transform.scale(
                      scale: at(0.03 * i, Curves.easeOutBack),
                      child: Container(
                        width: w,
                        height: h,
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: Radii.button,
                          border: const Border.fromBorderSide(hairline),
                        ),
                      ),
                    ),
                  ),
                ),
              const Center(child: PlusMark(Mark.check, size: 70)),
            ],
          );
        },
      ),
    ),
  );
}
