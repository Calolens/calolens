import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../log/draft.dart';
import 'portion_sheet.dart';

final _resultsProvider = FutureProvider.autoDispose
    .family<List<FoodMatch>, String>(
      (ref, q) => ref
          .watch(foodsProvider)
          .search(q, cuisines: ref.watch(settingsProvider).cuisines),
    );

/// Favourites first, then recent foods, then the user's own.
final _shortcutsProvider = FutureProvider.autoDispose<_Shortcuts>((ref) async {
  final foods = ref.watch(foodsProvider);
  final favourites = await ref.watch(favouritesProvider.future);
  final starred = await foods.byIds(favourites);
  final recent = await foods.byIds(await foods.recentIds());
  return (
    favourites: starred,
    recent: [
      for (final f in recent)
        if (!favourites.contains(f.id)) f,
    ],
  );
});

typedef _Shortcuts = ({List<Food> favourites, List<Food> recent});

/// Offline food search. Pops with a [DraftItem].
///
/// With [foodOnly] it pops with the [Food], for replacing an item in review.
class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key, this.query = '', this.foodOnly = false});

  final String query;
  final bool foodOnly;

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  late final _field = TextEditingController(text: widget.query);
  late String _query = widget.query;
  Timer? _wait;

  @override
  void dispose() {
    _wait?.cancel();
    _field.dispose();
    super.dispose();
  }

  void _typed(String t) {
    _wait?.cancel();
    _wait = Timer(
      const Duration(milliseconds: 180),
      () => setState(() => _query = t.trim()),
    );
  }

  Future<void> _pick(Food f) async {
    if (widget.foodOnly) return context.pop(f);
    final r = await showPortionSheet(context, f);
    if (r != null && mounted) {
      context.pop(DraftItem.pick(f, r.$1, Origin.search, fat: r.$2));
    }
  }

  Future<void> _addOwn() async {
    final f = await context.push<Food>(
      Uri(path: '/food/new', queryParameters: {'name': _query}).toString(),
    );
    if (f != null && mounted) await _pick(f);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.only(right: 16),
          child: TextField(
            controller: _field,
            autofocus: true,
            textInputAction: TextInputAction.search,
            onChanged: _typed,
            decoration: InputDecoration(
              isDense: true,
              hintText: l.searchHint,
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _field.text.isEmpty
                  ? null
                  : IconButton(
                      tooltip: l.clear,
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        _field.clear();
                        setState(() => _query = '');
                      },
                    ),
            ),
          ),
        ),
      ),
      body: _query.isEmpty ? _shortcuts() : _results(),
    );
  }

  Widget _addOwnTile() => ListTile(
    leading: const Icon(Icons.add),
    title: Text(context.l.addOwnFood),
    onTap: _addOwn,
  );

  Widget _shortcuts() {
    final l = context.l, s = ref.watch(_shortcutsProvider).value;
    return ListView(
      children: [
        for (final (title, foods) in [
          (l.favourites, s?.favourites ?? const <Food>[]),
          (l.recent, s?.recent ?? const <Food>[]),
        ])
          if (foods.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
              child: Text(title, style: context.text.titleSmall),
            ),
            for (final f in foods) FoodTile(f, onTap: () => _pick(f)),
          ],
        if (s != null && s.favourites.isEmpty && s.recent.isEmpty)
          Padding(
            padding: const EdgeInsets.all(24),
            child: Text(l.searchIntro, textAlign: TextAlign.center),
          ),
        _addOwnTile(),
      ],
    );
  }

  Widget _results() {
    final l = context.l, results = ref.watch(_resultsProvider(_query));
    return results.when(
      skipLoadingOnReload: true,
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text(l.searchFailed)),
      data: (list) => ListView.builder(
        itemCount: list.length + 1 + (list.isEmpty ? 1 : 0),
        itemBuilder: (context, i) {
          if (list.isEmpty && i == 0) {
            return Padding(
              padding: const EdgeInsets.all(24),
              child: Text(l.noResults(_query), textAlign: TextAlign.center),
            );
          }
          if (i >= list.length) return _addOwnTile();
          final f = list[i].food;
          return FoodTile(f, onTap: () => _pick(f));
        },
      ),
    );
  }
}

class FoodTile extends ConsumerWidget {
  const FoodTile(this.food, {required this.onTap, super.key});

  final Food food;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, p = food.defaultPortion;
    final hide = ref.watch(settingsProvider.select((s) => s.hideNumbers));
    return ListTile(
      title: Text(food.title),
      subtitle: Text(
        [
          l.portion(p.quantity, p.unit, p.grams),
          l.source(food.source),
        ].join(' · '),
      ),
      trailing: hide
          ? null
          : Text(l.kcal(fmt(food.per100g.forGrams(p.grams).kcal))),
      onTap: onTap,
      onLongPress: food.source == FoodSource.user
          ? () => context.push('/food/${Uri.encodeComponent(food.id)}')
          : null,
    );
  }
}
