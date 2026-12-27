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

  /// The foods of [_view] with the words of the search, before the filters.
  List<Food> _found(({List<Food> foods, List<Food> hidden}) all) {
    final l = context.l;
    final stars = ref.watch(favouritesProvider).value ?? const <String>{};
    final typed = normalise(_query).split(' ');
    return [
      for (final f in _view == FoodView.hidden ? all.hidden : all.foods)
        if (switch (_view) {
              FoodView.all || FoodView.hidden => true,
              FoodView.yours => isOwnFood(f),
              FoodView.edited => f.edited,
              FoodView.favourites => stars.contains(f.id),
            } &&
            (_query.isEmpty ||
                _named.contains(f.id) ||
                _has(normalise('${f.title} ${l.food(f)}'), typed)))
          f,
    ];
  }

  static bool _has(String name, List<String> typed) =>
      typed.every((w) => name.startsWith(w) || name.contains(' $w'));

  /// The names are worked out once, because comparing asks for them often.
  List<Food> _sorted(Iterable<Food> foods) {
    final l = context.l;
    final sources = ref.read(settingsProvider).foodSources;
    final typed = normalise(_query);
    final rows = [
      for (final f in foods)
        (
          food: f,
          name: l.food(f).toLowerCase(),
          // With a search, names that start with it come first.
          first: typed.isEmpty || normalise(l.food(f)).startsWith(typed)
              ? 0
              : 1,
          value: switch (_filter.order) {
            FoodOrder.source => sources.place(f.source).toDouble(),
            FoodOrder.name => 0.0,
            FoodOrder.kcal => -f.per100g.kcal,
            FoodOrder.protein => -f.per100g.protein,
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
      return v != 0 ? v : a.name.compareTo(b.name);
    });
    return [for (final r in rows) r.food];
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
    final found = all == null ? const <Food>[] : _found(all);
    final rows = _sorted(found.where(_filter.lets));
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
                        : _Row(rows[i - 1]),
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
  const _Row(this.food);

  final Food food;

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
          if (!hide) ...[
            if (large) l.kcal(fmt(n.kcal)),
            macros,
          ] else
            l.sourceTitle(food.source),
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
