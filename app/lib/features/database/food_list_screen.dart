import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/signs.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/not_opened.dart';
import '../../widgets/surfaces.dart';
import '../pictures/food_sign.dart';
import 'all_foods.dart';

/// Which foods the list shows.
enum FoodView { all, yours, edited, favourites, hidden }

enum FoodOrder { source, name, kcal, protein }

/// What the filter sheet sets.
@immutable
class FoodFilter {
  const FoodFilter({
    this.kinds = const {},
    this.sources = const {},
    this.order = FoodOrder.source,
  });

  final Set<FoodKind> kinds;
  final Set<FoodSource> sources;
  final FoodOrder order;

  int get count => kinds.length + sources.length;

  FoodFilter copyWith({
    Set<FoodKind>? kinds,
    Set<FoodSource>? sources,
    FoodOrder? order,
  }) => FoodFilter(
    kinds: kinds ?? this.kinds,
    sources: sources ?? this.sources,
    order: order ?? this.order,
  );

  bool lets(Food f) =>
      (kinds.isEmpty || kinds.contains(f.kind)) &&
      (sources.isEmpty || sources.contains(f.source));
}

/// The IDs of the food database that have every word of a search.
final _namedProvider = FutureProvider.autoDispose.family<Set<String>, String>(
  (ref, q) => ref.watch(foodsProvider).named(q),
);

/// A food with its names in the form that the search compares.
class _Named {
  _Named(this.food, String shown, {required this.hidden})
    : name = shown.toLowerCase(),
      label = normalise(shown),
      _title = normalise(food.title);

  final Food food;
  final bool hidden;
  final String name, label, _title;

  bool has(List<String> words) => words.every(
    (w) =>
        _title.startsWith(w) ||
        _title.contains(' $w') ||
        label.startsWith(w) ||
        label.contains(' $w'),
  );
}

/// Every food there is, to look at, change, hide or add.
class FoodListScreen extends ConsumerStatefulWidget {
  const FoodListScreen({super.key});

  @override
  ConsumerState<FoodListScreen> createState() => _FoodListScreenState();
}

class _FoodListScreenState extends ConsumerState<FoodListScreen> {
  final _field = TextEditingController();
  Timer? _wait;
  String _query = '';
  FoodView _view = FoodView.all;
  FoodFilter _filter = const FoodFilter();

  /// The names of the last search, until the next ones are there.
  Set<String> _named = const {};

  @override
  void dispose() {
    _wait?.cancel();
    _field.dispose();
    super.dispose();
  }

  void _typed(String t) {
    _wait?.cancel();
    _wait = Timer(
      const Duration(milliseconds: 150),
      () => setState(() => _query = t.trim()),
    );
  }

  void _clear() {
    _wait?.cancel();
    _field.clear();
    setState(() => _query = '');
  }

  /// All names are prepared once: there are about 16,000 foods, and the page is
  /// drawn again with every letter and while the keyboard moves.
  List<_Named> _index = const [];
  Object? _indexOf;

  /// Names that more than one food has, such as paneer in two sources.
  Set<String> _twins = const {};

  List<_Named> _prepared(({List<Food> foods, List<Food> hidden}) all) {
    final l = context.l, of = (all, l.localeName);
    if (of != _indexOf) {
      _indexOf = of;
      _index = [
        for (final (foods, hidden) in [(all.foods, false), (all.hidden, true)])
          for (final f in foods) _Named(f, l.food(f), hidden: hidden),
      ]..sort((a, b) => a.name.compareTo(b.name));
      final seen = <String>{};
      _twins = {
        for (final n in _index)
          if (!n.hidden && !seen.add(n.label)) n.label,
      };
    }
    return _index;
  }

  /// What the list last showed, and from what it was made.
  ({List<Food> found, List<Food> rows}) _shown = (found: [], rows: []);
  Object? _shownOf;

  /// The foods of [_view] with the words of the search, before the filters and
  /// with them.
  ({List<Food> found, List<Food> rows}) _show(
    ({List<Food> foods, List<Food> hidden}) all,
  ) {
    final stars = ref.watch(favouritesProvider).value ?? const <String>{};
    final sources = ref.watch(settingsProvider.select((s) => s.foodSources));
    final index = _prepared(all);
    final of = (index, _view, _query, _filter, _named, stars, sources);
    if (of == _shownOf) return _shown;
    _shownOf = of;
    final typed = normalise(_query), words = typed.split(' ');
    final found = [
      for (final n in index)
        if (n.hidden == (_view == FoodView.hidden) &&
            switch (_view) {
              FoodView.all || FoodView.hidden => true,
              FoodView.yours => isOwnFood(n.food),
              FoodView.edited => n.food.edited,
              FoodView.favourites => stars.contains(n.food.id),
            } &&
            (_query.isEmpty || _named.contains(n.food.id) || n.has(words)))
          n,
    ];
    final rows = [
      for (final (i, n) in found.indexed)
        if (_filter.lets(n.food))
          (
            food: n.food,
            // They are in the order of their names already.
            place: i,
            // With a search, names that start with it come first.
            first: typed.isEmpty || n.label.startsWith(typed) ? 0 : 1,
            value: switch (_filter.order) {
              FoodOrder.source => sources.place(n.food.source).toDouble(),
              FoodOrder.name => 0.0,
              FoodOrder.kcal => -n.food.per100g.kcal,
              FoodOrder.protein => -n.food.per100g.protein,
            },
          ),
    ];
    final named = switch (_filter.order) {
      FoodOrder.source || FoodOrder.name => true,
      FoodOrder.kcal || FoodOrder.protein => false,
    };
    rows.sort((a, b) {
      if (named && a.first != b.first) return a.first - b.first;
      final v = a.value.compareTo(b.value);
      return v != 0 ? v : a.place - b.place;
    });
    return _shown = (
      found: [for (final n in found) n.food],
      rows: [for (final r in rows) r.food],
    );
  }

  Future<void> _add() async {
    final food = await context.push<Food>('/food/new');
    if (food != null && mounted) setState(() => _view = FoodView.yours);
  }

  Future<void> _openFilter(List<Food> found) async {
    FocusScope.of(context).unfocus();
    final l = context.l;
    final next = await showAppSheet<FoodFilter>(
      context,
      title: l.filter,
      builder: (_) => _FilterSheet(_filter, found),
    );
    if (next != null) setState(() => _filter = next);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, loaded = ref.watch(allFoodsProvider);
    final all = loaded.value;
    if (loaded.hasError && all == null) {
      return NotOpened(
        title: l.allFoods,
        problem: l.searchFailed,
        retry: () => ref.refresh(allFoodsProvider.future),
      );
    }
    var waiting = all == null;
    if (_query.isNotEmpty) {
      final named = ref.watch(_namedProvider(_query));
      if (named.value case final ids?) {
        _named = ids;
      } else {
        waiting = true;
      }
    }
    final (:found, :rows) = all == null
        ? (found: const <Food>[], rows: const <Food>[])
        : _show(all);
    return AppPage(
      title: l.allFoods,
      actions: [
        CircleButton(icon: AppIcons.add, label: l.addOwnFood, onTap: _add),
      ],
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: Gap.page),
                child: _search(),
              ),
            ),
          ),
          _chips(found),
          Expanded(
            child: waiting && rows.isEmpty
                ? const Padding(
                    padding: EdgeInsets.all(Gap.page),
                    child: TextShimmer(),
                  )
                : rows.isEmpty
                ? _none()
                : LongList(
                    key: ValueKey((_view, _query, _filter)),
                    top: Gap.x4,
                    count: rows.length + 1,
                    builder: (context, i) => i == 0
                        ? Padding(
                            padding: const EdgeInsets.only(bottom: Gap.x9),
                            child: Semantics(
                              liveRegion: true,
                              child: Text(
                                l.foodsCounted(rows.length),
                                style: context.text.bodySmall,
                              ),
                            ),
                          )
                        : _Row(
                            rows[i - 1],
                            twin: _twins.contains(
                              normalise(l.food(rows[i - 1])),
                            ),
                          ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _search() => TextField(
    controller: _field,
    textInputAction: TextInputAction.search,
    onChanged: _typed,
    style: context.text.bodyLarge?.copyWith(height: 1.25),
    decoration: InputDecoration(
      hint: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: AlignmentDirectional.centerStart,
        child: Text(context.l.searchHint),
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: Gap.x18),
      prefixIcon: const Icon(AppIcons.search),
      suffixIcon: ListenableBuilder(
        listenable: _field,
        builder: (_, _) => _field.text.isEmpty
            ? const SizedBox.shrink()
            : IconButton(
                tooltip: context.l.clear,
                icon: const Icon(AppIcons.close),
                onPressed: _clear,
              ),
      ),
    ),
  );

  Widget _chips(List<Food> found) {
    final l = context.l, on = _filter.count;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(
        horizontal: Gap.page,
        vertical: Gap.x9,
      ),
      child: Row(
        spacing: Gap.x7,
        children: [
          Semantics(
            button: true,
            child: FilterChip(
              avatar: Icon(
                AppIcons.tune,
                size: 18,
                color: on > 0 ? Hue.white : Hue.obsidian,
              ),
              label: Text(on == 0 ? l.filter : l.filtersOn(on)),
              selected: on > 0,
              onSelected: (_) => _openFilter(found),
            ),
          ),
          for (final (v, name) in [
            (FoodView.all, l.filterAll),
            (FoodView.yours, l.tagYours),
            (FoodView.edited, l.filterEdited),
            (FoodView.favourites, l.favourites),
            (FoodView.hidden, l.filterHidden),
          ])
            ChoiceChip(
              label: Text(name),
              selected: v == _view,
              onSelected: (_) {
                Feel.select();
                setState(() => _view = v);
              },
            ),
        ],
      ),
    );
  }

  /// Why the list is empty, and the way on.
  Widget _none() {
    final l = context.l, narrowed = _query.isNotEmpty || _filter.count > 0;
    return PageBody(
      children: [
        Semantics(
          header: true,
          liveRegion: true,
          child: Text(l.noFoodsHere, style: context.text.headlineLarge),
        ),
        const SizedBox(height: Gap.x13),
        Text(
          narrowed
              ? l.noFoodsFilter
              : switch (_view) {
                  FoodView.all => l.noFoodsFilter,
                  FoodView.yours => l.noFoodsYours,
                  FoodView.edited => l.noFoodsEdited,
                  FoodView.favourites => l.noFoodsFavourites,
                  FoodView.hidden => l.noFoodsHidden,
                },
          style: context.text.bodyMedium,
        ),
        const SizedBox(height: Gap.x26),
        if (_filter.count > 0)
          FilledButton(
            onPressed: () =>
                setState(() => _filter = FoodFilter(order: _filter.order)),
            child: Text(l.filterClear),
          )
        else if (_view == FoodView.yours || _query.isNotEmpty)
          FilledButton(onPressed: _add, child: Text(l.addOwnFood)),
      ],
    );
  }
}

class _Row extends ConsumerWidget {
  const _Row(this.food, {required this.twin});

  final Food food;

  /// Whether another food has the same name, so that the source tells them
  /// apart.
  final bool twin;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, n = food.per100g, large = context.largeText;
    final hide = ref.watch(settingsProvider.select((s) => s.hideNumbers));
    final macros = l.goalMacros(
      fmtGrams(n.protein),
      fmtGrams(n.carbs),
      fmtGrams(n.fat),
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: Gap.x4),
      child: RowTile(
        leading: context.wide ? FoodSign(id: food.id, name: food.name) : null,
        title: l.food(food),
        note: [
          if (food.edited) l.filterEdited,
          if (!hide) ...[if (large) l.kcal(fmt(n.kcal)), macros],
          if (hide || twin) l.sourceTitle(food.source),
        ].join('\n'),
        trailing: hide || large
            ? null
            : Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                spacing: Gap.x4,
                children: [
                  Text(
                    fmt(n.kcal),
                    style: CountTo.figures(context.text.titleMedium),
                  ),
                  Text(l.kcalUnit, style: context.text.bodySmall),
                ],
              ),
        onTap: () =>
            context.push('/food/${Uri.encodeComponent(food.id)}').ignore(),
      ),
    );
  }
}

/// Kind, source and order. The button says how many foods remain.
class _FilterSheet extends StatefulWidget {
  const _FilterSheet(this.filter, this.foods);

  final FoodFilter filter;
  final List<Food> foods;

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late FoodFilter _filter = widget.filter;

  void _set(FoodFilter f) {
    Feel.select();
    setState(() => _filter = f);
  }

  static Set<T> _flip<T>(Set<T> all, T v) =>
      all.contains(v) ? all.difference({v}) : {...all, v};

  @override
  Widget build(BuildContext context) {
    final l = context.l, left = widget.foods.where(_filter.lets).length;
    final sources = {for (final f in widget.foods) f.source};
    Widget group(String title, List<Widget> chips) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(title, style: context.text.titleSmall),
        ),
        const SizedBox(height: Gap.x7),
        Wrap(
          spacing: Gap.x7,
          runSpacing: context.largeText ? Gap.x7 : 0,
          children: chips,
        ),
        const SizedBox(height: Gap.x18),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        group(l.foodOrder, [
          for (final (o, name) in [
            (FoodOrder.source, l.foodSource),
            (FoodOrder.name, l.orderName),
            (FoodOrder.kcal, l.orderKcal),
            (FoodOrder.protein, l.orderProtein),
          ])
            ChoiceChip(
              label: Text(name),
              selected: o == _filter.order,
              onSelected: (_) => _set(_filter.copyWith(order: o)),
            ),
        ]),
        group(l.foodKind, [
          for (final k in FoodKind.values)
            FilterChip(
              avatar: Icon(
                kindSign(k),
                size: 18,
                color: _filter.kinds.contains(k) ? Hue.white : Hue.obsidian,
              ),
              label: Text(l.foodKindName(k)),
              selected: _filter.kinds.contains(k),
              onSelected: (_) =>
                  _set(_filter.copyWith(kinds: _flip(_filter.kinds, k))),
            ),
        ]),
        if (sources.length > 1 || _filter.sources.isNotEmpty)
          group(l.foodSource, [
            for (final s in FoodSource.values)
              if (sources.contains(s) || _filter.sources.contains(s))
                FilterChip(
                  label: Text(
                    s == FoodSource.aiEstimate ? l.sourceAi : l.sourceTitle(s),
                  ),
                  selected: _filter.sources.contains(s),
                  onSelected: (_) => _set(
                    _filter.copyWith(sources: _flip(_filter.sources, s)),
                  ),
                ),
          ]),
        FilledButton(
          onPressed: () => Navigator.pop(context, _filter),
          child: Text(l.filterShow(left, fmt(left.toDouble()))),
        ),
        if (_filter.count > 0) ...[
          const SizedBox(height: Gap.x9),
          OutlinedButton(
            onPressed: () => _set(FoodFilter(order: _filter.order)),
            child: Text(l.filterClear),
          ),
        ],
      ],
    );
  }
}
