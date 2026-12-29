import 'dart:math' as math;

import 'package:ai_core/ai_core.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/signs.dart';
import '../../core/ai_log.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../core/units.dart';
import '../../widgets/signed_line.dart';
import '../../widgets/surfaces.dart';
import '../../widgets/whole_words.dart';
import '../food/custom_food_screen.dart';
import 'draft.dart';
import 'summary.dart';
import '../../widgets/grow.dart';

/// The search page for another food in place of [item].
String searchFor(DraftItem item) => Uri(
  path: '/search',
  queryParameters: {'q': item.heard, 'food': '1'},
).toString();

enum _Ask { match, food, amount, fat }

/// Every open question, least certain food first.
List<(DraftItem, _Ask)> _questions(List<DraftItem> items) => [
  for (final i in items)
    if (i.food == null)
      (i, _Ask.match)
    else ...[
      if (i.doubts.contains(Doubt.food)) (i, _Ask.food),
      if (i.doubts.contains(Doubt.amount) || i.doubts.contains(Doubt.hidden))
        (i, _Ask.amount),
      if (i.doubts.contains(Doubt.fat) && i.asksFat && i.fat != null)
        (i, _Ask.fat),
    ],
];

/// How many questions are still open.
int openQuestions(List<DraftItem> items) => _questions(items).length;

/// The five amounts nearest to [q], which is always one of them.
List<double> amountsAround(double q, PortionUnit unit) {
  final Set<double> all;
  if (unit.isWeight) {
    final step = q >= 40 ? 10 : 1;
    all = {
      q,
      for (final f in [0.5, 1.5, 2, 3])
        math.max(1, (q * f / step).round() * step).toDouble(),
    };
  } else {
    all = {
      ...portionSteps.skip(1),
      q,
      if (q > 3) ...[q - 2, q - 1, q + 1, q + 2],
    };
  }
  final near = all.toList()
    ..sort((a, b) => (a - q).abs().compareTo((b - q).abs()));
  return near.take(5).toList()..sort();
}

/// Shakes its child, to point at what has to be done first.
class Nudge extends StatefulWidget {
  const Nudge({required this.child, super.key});

  final Widget child;

  @override
  State<Nudge> createState() => NudgeState();
}

class NudgeState extends State<Nudge> with SingleTickerProviderStateMixin {
  late final _shake = AnimationController(vsync: this, duration: Motion.move);

  void shake() {
    if (!MediaQuery.disableAnimationsOf(context)) _shake.forward(from: 0);
  }

  @override
  void dispose() {
    _shake.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _shake,
    builder: (_, child) => Transform.translate(
      offset: Offset(
        Gap.x7 * math.sin(_shake.value * math.pi * 4) * (1 - _shake.value),
        0,
      ),
      child: child,
    ),
    child: widget.child,
  );
}

/// The open questions as a pile of yellow notes. Only the top one can be
/// answered, and the next one comes to the same place, so the thumb stays.
class QuestionDeck extends StatefulWidget {
  const QuestionDeck(
    this.items, {
    required this.onAnswer,
    required this.onRemove,
    required this.onOpen,
    required this.onSent,
    super.key,
  });

  final List<DraftItem> items;
  final void Function(DraftItem) onAnswer;
  final void Function(DraftItem) onRemove;

  /// Opens the sheet with every amount and measure.
  final void Function(DraftItem) onOpen;

  /// A food was sent to this provider for an estimate.
  final void Function(String provider) onSent;

  @override
  State<QuestionDeck> createState() => _QuestionDeckState();
}

class _QuestionDeckState extends State<QuestionDeck> {
  @override
  void didUpdateWidget(QuestionDeck old) {
    super.didUpdateWidget(old);
    final now = _questions(widget.items).firstOrNull;
    final before = _questions(old.items).firstOrNull;
    if (now == null || (now.$1.key, now.$2) == (before?.$1.key, before?.$2)) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // The new question starts where the old one did, maybe above the page.
      Scrollable.ensureVisible(
        context,
        duration: Motion.of(context, Motion.move),
        curve: Motion.curve,
        alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtStart,
      ).ignore();
      final (item, ask) = now;
      final (question, hint) = _words(context, item, ask);
      SemanticsService.sendAnnouncement(
        View.of(context),
        [
          if (ask == _Ask.amount || ask == _Ask.fat) context.l.food(item.food!),
          question,
          ?hint,
        ].join('. '),
        Directionality.of(context),
      ).ignore();
    });
  }

  @override
  Widget build(BuildContext context) {
    final open = _questions(widget.items);
    return ClipRect(
      clipper: const _OpenSides(),
      child: Grow(
        clip: Clip.none,
        child: open.isEmpty
            ? const SizedBox(width: double.infinity)
            : Padding(
                padding: const EdgeInsets.only(top: Gap.x26),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AnimatedSwitcher(
                      duration: Motion.of(context, Motion.move),
                      switchOutCurve: Curves.easeInCubic,
                      layoutBuilder: (top, below) => Stack(
                        clipBehavior: Clip.none,
                        children: [
                          // The next note lies ready while the answered one
                          // leaves. The same wrapper keeps the state of both.
                          for (final c in [?top, ...below])
                            Align(
                              key: ValueKey(c.key),
                              alignment: Alignment.topCenter,
                              heightFactor: c == top ? 1 : 0,
                              child: c,
                            ),
                        ],
                      ),
                      transitionBuilder: _peel,
                      child: _card(open),
                    ),
                    for (var i = 1; i < math.min(open.length, 3); i++)
                      _Edge(inset: Gap.x18 * i),
                  ],
                ),
              ),
      ),
    );
  }

  /// An answered note is pulled off the pile, to the left in most languages.
  static Widget _peel(Widget child, Animation<double> a) => AnimatedBuilder(
    animation: a,
    builder: (context, child) {
      final turn = Directionality.of(context) == TextDirection.rtl ? -1 : 1;
      final away = a.status == AnimationStatus.reverse ? 1 - a.value : 0.0;
      return FractionalTranslation(
        translation: Offset(-1.2 * away * turn, 0),
        child: Transform.rotate(angle: -0.12 * away * turn, child: child),
      );
    },
    child: child,
  );

  Widget _card(List<(DraftItem, _Ask)> open) {
    final (item, ask) = open.first;
    return Sticker(
      key: ValueKey((item.key, ask)),
      color: Hue.ask,
      child: switch (ask) {
        _Ask.match => _Match(
          item,
          open.length,
          onAnswer: widget.onAnswer,
          onRemove: () => widget.onRemove(item),
          onSent: widget.onSent,
        ),
        _Ask.food => _WhichFood(item, open.length, onAnswer: widget.onAnswer),
        _Ask.amount => _HowMuch(
          item,
          open.length,
          onAnswer: widget.onAnswer,
          onOther: () => widget.onOpen(item),
        ),
        _Ask.fat => _HowMuchFat(item, open.length, onAnswer: widget.onAnswer),
      },
    );
  }
}

/// Notes leave over the edge of the phone, but a taller one never covers what
/// stands below while the space for it grows.
class _OpenSides extends CustomClipper<Rect> {
  const _OpenSides();

  @override
  Rect getClip(Size size) =>
      Rect.fromLTRB(-2 * size.width, -Gap.x149, 3 * size.width, size.height);

  @override
  bool shouldReclip(_OpenSides old) => false;
}

/// A question, and what the app would answer.
(String, String?) _words(BuildContext context, DraftItem item, _Ask ask) {
  final l = context.l;
  return switch (ask) {
    _Ask.match => (l.noMatch(item.heard), null),
    _Ask.food => (l.askFood(item.heard), l.ourGuess(l.food(item.food!))),
    _Ask.amount => (
      item.doubts.contains(Doubt.hidden) ? l.askHidden : l.askAmount,
      l.ourGuess(portionText(context, item.portion)),
    ),
    _Ask.fat => (l.fatQuestion, l.ourGuess(l.fat(item.fat!).toLowerCase())),
  };
}

/// The edge of another note below the top one.
class _Edge extends StatelessWidget {
  const _Edge({required this.inset});

  final double inset;

  @override
  Widget build(BuildContext context) => Container(
    height: Gap.x7,
    margin: EdgeInsets.fromLTRB(inset, Gap.x4, inset, 0),
    decoration: BoxDecoration(
      color: Hue.ask,
      borderRadius: BorderRadius.vertical(bottom: Radii.card.bottomLeft),
    ),
  );
}

/// The food, how many questions are open, the question and what the app
/// thinks, above the answers.
class _Note extends StatelessWidget {
  const _Note(this.item, this.ask, this.open, {required this.answers});

  final DraftItem item;
  final _Ask ask;
  final int open;
  final Widget answers;

  @override
  Widget build(BuildContext context) {
    final tag = Tag(context.l.pleaseCheck(open));
    final (question, hint) = _words(context, item, ask);
    final name = ask == _Ask.amount || ask == _Ask.fat
        ? WholeWords(
            context.l.food(item.food!),
            style: context.text.titleMedium,
          )
        : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (context.largeText || name == null) ...[
          Align(alignment: AlignmentDirectional.centerStart, child: tag),
          if (name != null) ...[const SizedBox(height: Gap.x9), name],
        ] else
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: Gap.x9,
            children: [
              Expanded(child: name),
              tag,
            ],
          ),
        const SizedBox(height: Gap.x9),
        Semantics(
          header: true,
          child: WholeWords(question, style: context.text.headlineSmall),
        ),
        if (hint != null) ...[
          const SizedBox(height: Gap.x4),
          Text(hint, style: context.text.bodyMedium),
        ],
        const SizedBox(height: Gap.x18),
        answers,
      ],
    );
  }
}

/// Shows the chosen answer for a moment before the next question comes, and
/// takes only one answer.
class _Answers<T> extends StatefulWidget {
  const _Answers({
    required this.guess,
    required this.onAnswer,
    required this.builder,
  });

  final T? guess;
  final void Function(T) onAnswer;
  final Widget Function(T? chosen, void Function(T) choose) builder;

  @override
  State<_Answers<T>> createState() => _AnswersState<T>();
}

class _AnswersState<T> extends State<_Answers<T>> {
  T? _picked;

  Future<void> _choose(T v) async {
    if (_picked != null) return;
    Feel.select();
    setState(() => _picked = v);
    await Future<void>.delayed(Motion.of(context, Motion.quick));
    if (mounted) widget.onAnswer(v);
  }

  @override
  Widget build(BuildContext context) =>
      widget.builder(_picked ?? widget.guess, _choose);
}

/// The pill behind an answer: white on the yellow note, black once chosen.
class _Pill extends StatelessWidget {
  const _Pill({
    required this.black,
    required this.onTap,
    required this.child,
    this.chosen,
    this.describe,
  });

  final bool black;
  final VoidCallback? onTap;
  final Widget child;

  /// For screen readers. Null for a pill that is an action, not an answer.
  final bool? chosen;
  final String? describe;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    button: true,
    selected: chosen,
    label: describe,
    child: Pressable(
      borderRadius: Radii.button,
      color: black ? Hue.carbon : Hue.white,
      onTap: onTap,
      child: ExcludeSemantics(excluding: describe != null, child: child),
    ),
  );
}

/// A line of a list: an answer, or an action such as a search.
class _Line extends StatelessWidget {
  const _Line(
    this.label, {
    required this.onTap,
    this.chosen,
    this.main = false,
    this.icon,
    this.busy = false,
  });

  final String label;
  final VoidCallback? onTap;

  /// The answer the app would give, or the one just chosen. Null for an action.
  final bool? chosen;

  /// The best way on.
  final bool main;
  final IconData? icon;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final black = main || (chosen ?? false);
    final ink = black ? Hue.white : Hue.obsidian;
    return _Pill(
      black: black,
      chosen: chosen,
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: Gap.x53),
        padding: const EdgeInsets.symmetric(
          horizontal: Gap.x18,
          vertical: Gap.x9,
        ),
        alignment: AlignmentDirectional.centerStart,
        child: Row(
          spacing: Gap.x11,
          children: [
            Expanded(
              child: WholeWords(
                label,
                style: context.text.titleMedium?.copyWith(color: ink),
              ),
            ),
            if (busy)
              const SizedBox.square(
                dimension: 21,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            else if (icon != null)
              Icon(icon, size: 21, color: ink),
          ],
        ),
      ),
    );
  }
}

/// An answer in a grid: a large word or number, and what it weighs.
typedef _Cell = ({
  String label,
  String? weight,
  String? describe,
  bool? chosen,
  VoidCallback onTap,
});

/// Rows of [across] equal cells, with one size of text for all of them.
class _Grid extends StatelessWidget {
  const _Grid(this.cells, {required this.across});

  final List<_Cell> cells;
  final int across;

  @override
  Widget build(BuildContext context) {
    final large = context.text.titleLarge!, small = context.text.bodySmall!;
    final word = context.text.titleMedium!;
    return LayoutBuilder(
      builder: (context, box) {
        final width =
            (box.maxWidth - Gap.x7 * (across - 1)) / across - Gap.x9 * 2;
        double room(Iterable<String> texts, TextStyle style) =>
            sharedFit(context, texts, style, width);
        final fit = [
          room([
            for (final c in cells)
              if (c.weight != null) c.label,
          ], large),
          room([for (final c in cells) ?c.weight], small),
        ].reduce(math.min);
        // A long word such as "Other" does not make the numbers small.
        final wordFit = math.min(
          fit,
          room([
            for (final c in cells)
              if (c.weight == null) ...words(c.label),
          ], word),
        );
        Widget text(String text, TextStyle style, _Cell c) => Text(
          text,
          maxLines: c.weight == null ? 2 : 1,
          softWrap: c.weight == null,
          textAlign: TextAlign.center,
          style: style.copyWith(
            fontSize: style.fontSize! * (c.weight == null ? wordFit : fit),
            color: c.chosen ?? false ? Hue.white : Hue.obsidian,
          ),
        );
        Widget cell(_Cell c) => _Pill(
          black: c.chosen ?? false,
          chosen: c.chosen,
          describe: c.describe,
          onTap: c.onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: Gap.x70),
            padding: const EdgeInsets.symmetric(vertical: Gap.x9),
            alignment: Alignment.center,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                text(c.label, c.weight == null ? word : large, c),
                if (c.weight != null) text(c.weight!, small, c),
              ],
            ),
          ),
        );
        return Column(
          spacing: Gap.x7,
          children: [
            for (var i = 0; i < cells.length; i += across)
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: Gap.x7,
                  children: [
                    for (var j = i; j < i + across; j++)
                      Expanded(
                        child: j < cells.length
                            ? cell(cells[j])
                            : const SizedBox(),
                      ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

class _WhichFood extends StatelessWidget {
  const _WhichFood(this.item, this.open, {required this.onAnswer});

  final DraftItem item;
  final int open;
  final void Function(DraftItem) onAnswer;

  @override
  Widget build(BuildContext context) {
    final l = context.l, food = item.food!;
    final others = item.options.where((o) => o.id != food.id).take(3);
    return _Note(
      item,
      _Ask.food,
      open,
      answers: _Answers<Food>(
        guess: food,
        onAnswer: (f) => onAnswer(item.withFood(f)),
        builder: (chosen, choose) => Column(
          spacing: Gap.x7,
          children: [
            for (final f in [food, ...others])
              _Line(
                l.food(f),
                chosen: f.id == chosen?.id,
                icon: f.id == chosen?.id ? AppIcons.check : null,
                onTap: () => choose(f),
              ),
            _Line(
              l.somethingElse,
              icon: AppIcons.search,
              onTap: () async {
                final f = await context.push<Food>(searchFor(item));
                if (f != null) onAnswer(item.withFood(f));
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _HowMuch extends StatelessWidget {
  const _HowMuch(
    this.item,
    this.open, {
    required this.onAnswer,
    required this.onOther,
  });

  final DraftItem item;
  final int open;
  final void Function(DraftItem) onAnswer;
  final VoidCallback onOther;

  @override
  Widget build(BuildContext context) {
    final l = context.l, now = item.portion, unit = now.unit;
    Portion of(double q) => q == now.quantity
        ? now
        : Portion.resolve(
            q,
            unit,
            item.food!.servings,
            guess: unit.isWeight || now.quantity <= 0
                ? null
                : now.grams / now.quantity,
          );
    return _Note(
      item,
      _Ask.amount,
      open,
      answers: _Answers<double>(
        guess: now.quantity,
        onAnswer: (q) => onAnswer(item.withPortion(of(q))),
        builder: (chosen, choose) => _Grid(across: context.largeText ? 2 : 3, [
          for (final q in amountsAround(now.quantity, unit))
            if (of(q).isPlausible || q == now.quantity)
              (
                label: unit.isWeight
                    ? l.foodWeight(context.units, q, unit)
                    : l.quantity(q),
                weight: unit.isWeight
                    ? null
                    : context.units == Units.metric
                    ? l.measure(fmt(of(q).grams), 'g')
                    : l.foodWeight(context.units, of(q).grams),
                describe: l.portion(context.units, q, unit, of(q).grams),
                chosen: q == chosen,
                onTap: () => choose(q),
              ),
          (
            label: l.otherAmount,
            weight: null,
            describe: null,
            chosen: null,
            onTap: onOther,
          ),
        ]),
      ),
    );
  }
}

class _HowMuchFat extends StatelessWidget {
  const _HowMuchFat(this.item, this.open, {required this.onAnswer});

  final DraftItem item;
  final int open;
  final void Function(DraftItem) onAnswer;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return _Note(
      item,
      _Ask.fat,
      open,
      answers: _Answers<FatLevel>(
        guess: item.fat,
        onAnswer: (f) => onAnswer(item.withFat(f)),
        builder: (chosen, choose) => _Grid(across: 2, [
          for (final f in FatLevel.values)
            (
              label: l.fat(f),
              weight: null,
              describe: null,
              chosen: f == chosen,
              onTap: () => choose(f),
            ),
        ]),
      ),
    );
  }
}

/// Nothing in the database fits. The user picks, adds or removes the food.
class _Match extends ConsumerStatefulWidget {
  const _Match(
    this.item,
    this.open, {
    required this.onAnswer,
    required this.onRemove,
    required this.onSent,
  });

  final DraftItem item;
  final int open;
  final void Function(DraftItem) onAnswer;
  final VoidCallback onRemove;
  final void Function(String provider) onSent;

  @override
  ConsumerState<_Match> createState() => _MatchState();
}

class _MatchState extends ConsumerState<_Match> {
  bool _busy = false;
  Object? _error;

  /// How often the estimate failed in a row.
  int _failed = 0;

  /// The estimate, kept so that it is never asked and paid for twice.
  FoodSeed? _ready;

  void _use(Food? f) {
    if (f != null && mounted) widget.onAnswer(widget.item.withFood(f));
  }

  Future<void> _own([FoodSeed? seed]) async => _use(
    await context.push<Food>(
      '/food/new',
      extra: seed ?? FoodSeed(name: widget.item.heard, onLate: _use),
    ),
  );

  Future<void> _estimate(ActiveAi ai) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    widget.onSent(ai.name);
    try {
      final (r, _) = await ref
          .read(aiLogProvider)
          .run(
            ai.provider.id,
            'estimate',
            () => ai.provider.estimate(widget.item.heard),
          );
      if (!mounted) return;
      final e = r.value;
      final seed = FoodSeed(
        name: widget.item.heard,
        onLate: _use,
        source: FoodSource.aiEstimate,
        servingGrams: e.servingGrams.roundToDouble(),
        per100g: Nutrients(
          kcal: e.kcal,
          protein: e.protein,
          carbs: e.carbs,
          fat: e.fat,
          fiber: e.fiber,
        ),
      );
      setState(() {
        _busy = false;
        _failed = 0;
        _ready = seed;
      });
      // Not over another page or sheet that was opened while it was on its way.
      if (ModalRoute.of(context)?.isCurrent ?? true) await _own(seed);
    } on AiException catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _failed++;
          _error = e;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, ai = ref.watch(jobAiProvider(AiJob.text)).value;
    return _Note(
      widget.item,
      _Ask.match,
      widget.open,
      answers: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Gap.x7,
        children: [
          _Line(
            l.searchFood,
            main: true,
            icon: AppIcons.search,
            onTap: () async =>
                _use(await context.push<Food>(searchFor(widget.item))),
          ),
          if (_ready case final seed?)
            _Line(
              l.checkEstimate,
              icon: AppIcons.sparkle,
              onTap: () => _own(seed),
            )
          else if (ai != null)
            _Line(
              l.askForEstimate(ai.name),
              icon: vendorSign(ai.setup.vendor),
              busy: _busy,
              onTap: _busy ? null : () => _estimate(ai),
            ),
          if (_error case final e?) ...[
            ProblemLine(l.again(_failed, l.aiError(e, ai?.name ?? ''))),
            if (needsAiSettings(e))
              _Line(
                l.openAiSettings,
                icon: AppIcons.settings,
                onTap: () async {
                  await context.push('/engine');
                  if (mounted) setState(() => _error = null);
                },
              ),
          ],
          _Line(l.addOwnFood, icon: AppIcons.add, onTap: _own),
          _Line(l.remove, icon: AppIcons.close, onTap: widget.onRemove),
        ],
      ),
    );
  }
}
