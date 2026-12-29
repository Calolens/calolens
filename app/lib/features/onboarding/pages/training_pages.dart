import 'dart:math' as math;

import 'package:food_core/food_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:training_core/training_core.dart';

import '../../../core/motion.dart';
import '../../../core/state.dart';
import '../../../core/text.dart';
import '../../../core/theme.dart';
import '../../../widgets/common.dart';
import '../../../widgets/controls.dart';
import '../../../widgets/fold.dart';
import '../../../widgets/surfaces.dart';
import '../../../widgets/whole_words.dart';
import '../../guides/guide.dart';
import '../../workout/figure/figure.dart';
import '../../workout/figure/moves.dart';
import '../../workout/workout_text.dart';
import '../../workout/workouts_screen.dart' show weekdayNames;
import '../answers.dart';
import '../onboarding_screen.dart';
import '../stage.dart';

StartPage trainingPage(StartContext c) {
  final l = c.context.l, f = c.form, days = f.trainingDays;
  return StartPage(
    cue: Cue(Act.training, count: days),
    title: l.startTraining,
    note: days == 0 ? l.startTrainingNote : null,
    guide: GuideId.training,
    children: [
      _Days(days, onChanged: (n) => f.set(() => f.days.set(n.toDouble()))),
      const SizedBox(height: Gap.x9),
      ExcludeSemantics(
        child: Text(
          l.startTrainingDays(days),
          textAlign: TextAlign.center,
          style: c.context.text.titleMedium,
        ),
      ),
      Fold(
        child: days == 0 || c.answers.young
            ? null
            : Padding(
                padding: const EdgeInsets.only(top: Gap.x18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: Gap.x9,
                  children: [
                    Text(
                      l.trainingAge,
                      textAlign: TextAlign.center,
                      style: c.context.text.bodyMedium,
                    ),
                    Segments<TrainingAge>(
                      options: [
                        (TrainingAge.beginner, l.trainingUnder2),
                        (TrainingAge.intermediate, l.training2to5),
                        (TrainingAge.advanced, l.trainingOver5),
                      ],
                      value: f.trained,
                      onChanged: (a) => f.set(() => f.trained = a),
                    ),
                  ],
                ),
              ),
      ),
    ],
  );
}

/// Seven dots, one for each day of a week. A tap or a pull fills them.
class _Days extends StatelessWidget {
  const _Days(this.value, {required this.onChanged});

  final int value;
  final void Function(int) onChanged;

  void _to(int n) {
    if (n == value || n < 0 || n > 7) return;
    Feel.step(up: n > value);
    onChanged(n);
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final each = box.maxWidth / 7;
      int day(Offset at) {
        final x = Directionality.of(context) == TextDirection.rtl
            ? box.maxWidth - at.dx
            : at.dx;
        return x < 0 ? 0 : (x / each).floor().clamp(0, 6) + 1;
      }

      return Semantics(
        slider: true,
        label: context.l.trainingDaysName,
        value: context.l.startTrainingDays(value),
        increasedValue: context.l.startTrainingDays((value + 1).clamp(0, 7)),
        decreasedValue: context.l.startTrainingDays((value - 1).clamp(0, 7)),
        onIncrease: () => _to(value + 1),
        onDecrease: () => _to(value - 1),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          // A second tap on the last dot takes it away.
          onTapUp: (d) {
            final n = day(d.localPosition);
            _to(n == value ? n - 1 : n);
          },
          onHorizontalDragUpdate: (d) => _to(day(d.localPosition)),
          child: SizedBox(
            height: 56,
            child: Row(
              children: [
                for (var i = 0; i < 7; i++)
                  Expanded(
                    child: Center(
                      child: AnimatedContainer(
                        duration: Motion.of(context, Motion.quick),
                        curve: Motion.curve,
                        width: i < value ? 36 : 26,
                        height: i < value ? 36 : 26,
                        decoration: BoxDecoration(
                          color: i < value
                              ? [Hue.pink, Hue.yellow, Hue.blue][i % 3]
                              : Hue.white,
                          shape: BoxShape.circle,
                          border: const Border.fromBorderSide(hairline),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

StartPage planPage(StartContext c) {
  final l = c.context.l, a = c.answers;
  return StartPage(
    stage: 0.17,
    cue: const Cue(Act.plan),
    title: l.startPlan,
    note: l.startPlanNote,
    guide: GuideId.training,
    actions: [
      FilledButton(
        onPressed: () => c.once(() => _follow(c, a.front)),
        child: Text(
          a.front?.name(l) == a.followed?.row.name && a.followed != null
              ? l.startNext
              : l.startPlanTake,
        ),
      ),
      OutlinedButton(
        onPressed: () => c.once(() => _follow(c, null)),
        child: Text(l.startNoPlan),
      ),
    ],
    children: [_Plans(a)],
  );
}

/// Follows a plan, or none, and offers the way back when there was one.
Future<void> _follow(StartContext c, PlanCard? card) async {
  final a = c.answers, l = c.context.l, now = a.followed;
  final name = card?.name(l);
  if (name == now?.row.name) return c.next();
  final training = c.ref.read(trainingProvider);
  final before = await training.plans();
  final kept = before.where((p) => p.name == name).firstOrNull;
  if (card == null) {
    await training.follow(null);
  } else if (kept != null) {
    await training.follow(kept.id);
  } else {
    await training.savePlan(
      name: name!,
      sessions: l.starterSessions(card.starter!),
      weekdays: card.starter!.weekdays,
    );
  }
  final plans = await training.watchPlans().first;
  a.change(() => a.followed = plans.where((p) => p.row.active).firstOrNull);
  if (now != null && c.context.mounted) {
    showMessage(
      c.context,
      name == null ? l.planStopped : l.planFollowed(name),
      action: MessageAction(
        label: l.undo,
        onPressed: () async {
          await training.restorePlans(before);
          a.change(() => a.followed = now);
        },
      ),
    );
  }
  await c.next();
}

/// The plans to swipe through. The one that is followed, or that fits the
/// days, is in front.
class _Plans extends StatefulWidget {
  const _Plans(this.answers);

  final Answers answers;

  @override
  State<_Plans> createState() => _PlansState();
}

class _PlansState extends State<_Plans> {
  PageController? _pages;
  late List<PlanCard> _cards;
  int _at = 0;

  /// The card that was in front when the last swipe came to rest.
  int _shown = 0;

  Answers get _a => widget.answers;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_pages != null) return;
    final l = context.l, now = _a.followed;
    final starters = [for (final s in _a.plans) PlanCard(starter: s)];
    _cards = [
      if (now != null && starters.every((c) => c.name(l) != now.row.name))
        PlanCard(own: now),
      ...starters,
    ];
    _at = now == null ? 0 : _cards.indexWhere((c) => c.name(l) == now.row.name);
    _shown = _at;
    _pages = PageController(initialPage: _at, viewportFraction: _shows);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _a.change(() => _a.front = _cards[_at]);
    });
  }

  @override
  void dispose() {
    _pages?.dispose();
    super.dispose();
  }

  static const _figure = 96.0, _least = 196.0, _shows = 0.86;

  static String _note(BuildContext context, PlanCard c) => c.starter != null
      ? context.l.starter(c.starter!).$2
      : weekdayNames(context, c.own!.row.weekdays);

  /// The room that the longest card needs, so that no word is cut off.
  double _height(BuildContext context, {required bool large}) {
    final l = context.l, text = context.text;
    final page = math.min(MediaQuery.sizeOf(context).width, 600.0);
    final inside = (page - 2 * Gap.page) * _shows - 2 * (Gap.x4 + Gap.x18);
    double tall(String s, TextStyle? style, double width) =>
        textSize(context, s, style!, width: width).height;
    return [
      for (final c in _cards)
        () {
          final figure = !large && c.starter != null;
          final beside = figure ? inside - _figure - Gap.x13 : inside;
          final fits = c.starter?.weekdays.length == _a.form.trainingDays;
          final name =
              tall(c.name(l), text.titleLarge, beside) +
              (fits
                  ? tall(l.startPlanFits, text.bodyMedium, beside) + Gap.x18
                  : 0);
          return (figure ? math.max(_figure, name) : name) +
              tall(_note(context, c), text.bodySmall, inside) +
              Gap.x11 +
              3 * Gap.x18;
        }(),
    ].fold(_least, math.max);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, large = context.largeText;
    return SizedBox(
      height: _height(context, large: large),
      child: NotificationListener<ScrollEndNotification>(
        // The rest of the page hears of it once the swipe is over. In the
        // middle of one, drawing it again would make the cards stumble.
        onNotification: (_) {
          if (_shown != _at) _a.change(() => _shown = _at);
          return false;
        },
        child: PageView.builder(
          controller: _pages,
          clipBehavior: Clip.none,
          itemCount: _cards.length,
          onPageChanged: (i) {
            Feel.select();
            _at = i;
            // A tap on the button may come first.
            _a.front = _cards[i];
          },
          itemBuilder: (_, i) {
            final card = _cards[i], starter = card.starter;
            final exercise = exercisesById[starter?.sessions.first.$2.first.id];
            final move = exercise == null ? null : moveOf(exercise.id);
            final fits = starter?.weekdays.length == _a.form.trainingDays;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: Gap.x4),
              child: MergeSemantics(
                child: PaperCard(
                  padding: const EdgeInsets.all(Gap.x18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: Gap.x11,
                    children: [
                      Row(
                        spacing: Gap.x13,
                        children: [
                          if (move != null && !large)
                            SizedBox.square(
                              dimension: _figure,
                              child: ExcludeSemantics(
                                child: IgnorePointer(
                                  // Every card has its figure from the start,
                                  // and the one in front moves.
                                  child: TickerMode(
                                    enabled: _shown == i,
                                    child: MovingFigure(exercise!, move),
                                  ),
                                ),
                              ),
                            ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: Gap.x7,
                              children: [
                                WholeWords(
                                  card.name(l),
                                  style: context.text.titleLarge,
                                ),
                                if (fits)
                                  Tag(l.startPlanFits, color: Hue.yellow),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Flexible(
                        child: Text(
                          _note(context, card),
                          style: context.text.bodySmall,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
