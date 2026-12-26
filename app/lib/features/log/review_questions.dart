import 'dart:math' as math;

import 'package:ai_core/ai_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/ai_log.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/surfaces.dart';
import '../food/custom_food_screen.dart';
import '../../widgets/whole_words.dart';
import 'analyser.dart';
import 'draft.dart';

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

/// The open questions as a pile of yellow notes. Only the top one can be
/// answered, and the next one comes to the same place, so the thumb stays.
class QuestionDeck extends StatefulWidget {
  const QuestionDeck(
    this.items, {
    required this.onAnswer,
    required this.onRemove,
    required this.onOpen,
    super.key,
  });

  final List<DraftItem> items;
  final void Function(DraftItem) onAnswer;
  final void Function(DraftItem) onRemove;

  /// Opens the sheet with every amount and measure.
  final void Function(DraftItem) onOpen;

  @override
  State<QuestionDeck> createState() => QuestionDeckState();
}

class QuestionDeckState extends State<QuestionDeck>
    with SingleTickerProviderStateMixin {
  late final _shake = AnimationController(vsync: this, duration: Motion.move);

  /// Points at the question that has to be answered.
  void nudge() {
    if (!MediaQuery.disableAnimationsOf(context)) _shake.forward(from: 0);
  }

  @override
  void dispose() {
    _shake.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final open = _questions(widget.items);
    return AnimatedSize(
      duration: Motion.of(context, Motion.move),
      curve: Motion.curve,
      alignment: Alignment.topCenter,
      // Notes leave over the edge of the phone.
      clipBehavior: Clip.none,
      child: open.isEmpty
          ? const SizedBox(width: double.infinity)
          : Padding(
              padding: const EdgeInsets.only(top: Gap.x26),
              child: AnimatedBuilder(
                animation: _shake,
                builder: (_, child) => Transform.translate(
                  offset: Offset(
                    Gap.x7 *
                        math.sin(_shake.value * math.pi * 4) *
                        (1 - _shake.value),
                    0,
                  ),
                  child: child,
                ),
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

  /// An answered note is pulled off the pile to the left.
  static Widget _peel(Widget child, Animation<double> a) => AnimatedBuilder(
    animation: a,
    builder: (_, child) {
      final away = a.status == AnimationStatus.reverse ? 1 - a.value : 0.0;
      return FractionalTranslation(
        translation: Offset(-1.2 * away, 0),
        child: Transform.rotate(angle: -0.12 * away, child: child),
      );
    },
    child: child,
  );

  Widget _card(List<(DraftItem, _Ask)> open) {
    final (item, ask) = open.first;
    return Sticker(
      key: ValueKey((item.key, ask)),
      color: Hue.ask,
      padding: const EdgeInsets.all(Gap.x18),
      child: switch (ask) {
        _Ask.match => _Match(
          item,
          open.length,
          onAnswer: widget.onAnswer,
          onRemove: () => widget.onRemove(item),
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
  const _Note({
    required this.question,
    required this.open,
    required this.answers,
    this.about,
    this.hint,
  });

  final String? about;
  final String question;
  final String? hint;
  final int open;
  final Widget answers;

  @override
  Widget build(BuildContext context) {
    final tag = Tag(context.l.pleaseCheck(open));
    final name = about == null
        ? null
        : WholeWords(about!, style: context.text.titleMedium);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (context.largeText || name == null) ...[
          Align(alignment: Alignment.centerLeft, child: tag),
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
          Text(hint!, style: context.text.bodyMedium),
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

/// One answer: a white pill on the yellow note, black once chosen.
class _Choice extends StatelessWidget {
  const _Choice(
    this.label, {
    required this.onTap,
    this.on = false,
    this.icon,
    this.sub,
    this.cell = false,
    this.describe,
    this.busy = false,
  });

  final String label;
  final VoidCallback? onTap;

  /// The answer the app would give, or the one just chosen.
  final bool on;
  final IconData? icon;
  final String? sub;

  /// A cell of a grid: large and centred. Otherwise a line of a list.
  final bool cell;
  final String? describe;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final ink = on ? Hue.white : Hue.obsidian;
    final mark = busy
        ? const SizedBox.square(
            dimension: 21,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : icon == null
        ? null
        : Icon(icon, size: 21, color: ink);
    return Semantics(
      container: true,
      button: true,
      selected: on,
      label: describe,
      child: Pressable(
        borderRadius: Radii.button,
        color: on ? Hue.carbon : Hue.white,
        onTap: onTap,
        child: ExcludeSemantics(
          excluding: describe != null,
          child: Container(
            constraints: BoxConstraints(minHeight: cell ? 66 : 53),
            padding: EdgeInsets.symmetric(
              horizontal: cell ? Gap.x9 : Gap.x18,
              vertical: Gap.x9,
            ),
            alignment: cell ? Alignment.center : Alignment.centerLeft,
            child: cell
                ? FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ?mark,
                        Text(
                          label,
                          style:
                              (sub == null
                                      ? context.text.titleMedium
                                      : context.text.titleLarge)
                                  ?.copyWith(color: ink),
                        ),
                        if (sub != null)
                          Text(
                            sub!,
                            style: context.text.bodySmall?.copyWith(color: ink),
                          ),
                      ],
                    ),
                  )
                : Row(
                    spacing: Gap.x11,
                    children: [
                      Expanded(
                        child: WholeWords(
                          label,
                          style: context.text.titleMedium?.copyWith(color: ink),
                        ),
                      ),
                      ?mark,
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

/// Rows of [across] equal cells.
class _Grid extends StatelessWidget {
  const _Grid(this.cells, {required this.across});

  final List<Widget> cells;
  final int across;

  @override
  Widget build(BuildContext context) => Column(
    spacing: Gap.x7,
    children: [
      for (var i = 0; i < cells.length; i += across)
        Row(
          spacing: Gap.x7,
          children: [
            for (var j = i; j < i + across; j++)
              Expanded(child: j < cells.length ? cells[j] : const SizedBox()),
          ],
        ),
    ],
  );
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
      open: open,
      question: l.askFood(item.heard),
      answers: _Answers<Food>(
        guess: food,
        onAnswer: (f) => onAnswer(item.withFood(f)),
        builder: (chosen, choose) => Column(
          spacing: Gap.x7,
          children: [
            for (final f in [food, ...others])
              _Choice(
                f.name,
                on: f.id == chosen?.id,
                icon: f.id == chosen?.id ? AppIcons.check : null,
                onTap: () => choose(f),
              ),
            _Choice(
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
      open: open,
      about: item.food!.title,
      question: item.doubts.contains(Doubt.hidden) ? l.askHidden : l.askAmount,
      hint: l.ourGuess(portionText(context, now)),
      answers: _Answers<double>(
        guess: now.quantity,
        onAnswer: (q) => onAnswer(item.withPortion(of(q))),
        builder: (chosen, choose) => _Grid(across: 3, [
          for (final q in amountsAround(now.quantity, unit))
            if (of(q).isPlausible || q == now.quantity)
              _Choice(
                unit.isWeight
                    ? '${fmtGrams(q)} ${l.unit(unit, q)}'
                    : formatQuantity(q),
                cell: true,
                sub: unit.isWeight ? null : '${fmt(of(q).grams)} g',
                describe: l.portion(q, unit, of(q).grams),
                on: q == chosen,
                onTap: () => choose(q),
              ),
          _Choice(l.otherAmount, cell: true, onTap: onOther),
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
      open: open,
      about: item.food!.title,
      question: l.fatQuestion,
      answers: _Answers<FatLevel>(
        guess: item.fat,
        onAnswer: (f) => onAnswer(item.withFat(f)),
        builder: (chosen, choose) => _Grid(across: 2, [
          for (final f in FatLevel.values)
            _Choice(
              l.fat(f),
              cell: true,
              on: f == chosen,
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
  });

  final DraftItem item;
  final int open;
  final void Function(DraftItem) onAnswer;
  final VoidCallback onRemove;

  @override
  ConsumerState<_Match> createState() => _MatchState();
}

class _MatchState extends ConsumerState<_Match> {
  bool _busy = false;
  Object? _error;

  void _use(Food? f) {
    if (f != null && mounted) widget.onAnswer(widget.item.withFood(f));
  }

  Future<void> _own([FoodSeed? seed]) async => _use(
    await context.push<Food>(
      '/food/new',
      extra: seed ?? FoodSeed(name: widget.item.heard),
    ),
  );

  Future<void> _estimate(ActiveAi ai) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final (r, _) = await ref
          .read(aiLogProvider)
          .run(
            ai.provider.id,
            'estimate',
            () => ai.provider.estimate(widget.item.heard),
          );
      if (!mounted) return;
      setState(() => _busy = false);
      final e = r.value;
      await _own(
        FoodSeed(
          name: widget.item.heard,
          source: FoodSource.aiEstimate,
          servingGrams: e.servingGrams.roundToDouble(),
          per100g: Nutrients(
            kcal: e.kcal,
            protein: e.protein,
            carbs: e.carbs,
            fat: e.fat,
            fiber: e.fiber,
          ),
        ),
      );
    } on AiException catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = e;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, ai = ref.watch(activeAiProvider).value;
    return _Note(
      open: widget.open,
      question: l.noMatch(widget.item.heard),
      answers: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Gap.x7,
        children: [
          _Choice(
            l.searchFood,
            on: true,
            icon: AppIcons.search,
            onTap: () async =>
                _use(await context.push<Food>(searchFor(widget.item))),
          ),
          if (ai != null)
            _Choice(
              l.askForEstimate(ai.name),
              icon: AppIcons.sparkle,
              busy: _busy,
              onTap: _busy ? null : () => _estimate(ai),
            ),
          if (_error != null)
            Semantics(
              liveRegion: true,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: Gap.x9,
                children: [
                  const Icon(
                    AppIcons.warning,
                    size: 21,
                    applyTextScaling: true,
                  ),
                  Expanded(
                    child: Text(
                      l.aiError(_error!, ai?.name ?? ''),
                      style: context.text.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
          _Choice(l.addOwnFood, icon: AppIcons.add, onTap: _own),
          _Choice(l.remove, icon: AppIcons.close, onTap: widget.onRemove),
        ],
      ),
    );
  }
}
