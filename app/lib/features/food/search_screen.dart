import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/foods.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/surfaces.dart';
import '../log/draft.dart';
import '../log/log_actions.dart';
import 'portion_sheet.dart';

final _resultsProvider = FutureProvider.autoDispose
    .family<List<FoodMatch>, String>(
      (ref, q) => ref
          .watch(foodsProvider)
          .search(q, cuisines: ref.watch(settingsProvider).cuisines),
    );

final _favouriteFoodsProvider = FutureProvider.autoDispose<List<Food>>(
  (ref) async => ref
      .watch(foodsProvider)
      .byIds(await ref.watch(favouritesProvider.future)),
);

/// Offline food search. Pops with the chosen items, a list of [DraftItem].
///
/// The plus on a row takes the usual amount at once, so several foods can be
/// chosen without leaving. A tap on the row asks for the amount first.
///
/// With [foodOnly] it pops with one [Food], to replace an item in review.
class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({
    super.key,
    this.query = '',
    this.foodOnly = false,
    this.slot = MealSlot.snack,
  });

  final String query;
  final bool foodOnly;
  final MealSlot slot;

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  late final _field = TextEditingController(text: widget.query);
  late String _query = widget.query;
  final _focus = FocusNode();
  final _chosen = <String, DraftItem>{};
  Timer? _wait;

  @override
  void dispose() {
    _wait?.cancel();
    _field.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _typed(String t) {
    _wait?.cancel();
    _wait = Timer(
      const Duration(milliseconds: 120),
      () => setState(() => _query = t.trim()),
    );
  }

  /// Adds with the usual amount, or takes the food out again.
  void _toggle(Food f, Portion p, FatLevel? fat) {
    Feel.add();
    setState(() {
      if (_chosen.remove(f.id) == null) {
        _chosen[f.id] = DraftItem.pick(f, p, Origin.search, fat: fat);
      }
    });
    // The next word replaces this one, so the next food can follow at once.
    if (_focus.hasFocus) {
      _field.selection = TextSelection(
        baseOffset: 0,
        extentOffset: _field.text.length,
      );
    }
  }

  Future<void> _open(Food f, [Portion? p, FatLevel? fat]) async {
    if (widget.foodOnly) return context.pop(f);
    final had = _chosen[f.id];
    final r = await showPortionSheet(
      context,
      f,
      initial: had?.portion ?? p,
      fat: had?.fat ?? fat,
    );
    if (r == null || !mounted) return;
    final item = DraftItem.pick(f, r.$1, Origin.search, fat: r.$2);
    // One food needs no second confirmation.
    if (_chosen.isEmpty) return context.pop([item]);
    setState(() => _chosen[f.id] = item);
  }

  Future<void> _addOwn() async {
    final f = await context.push<Food>(
      Uri(path: '/food/new', queryParameters: {'name': _query}).toString(),
    );
    if (f != null && mounted) await _open(f);
  }

  Widget _tile(Food f, {Portion? portion, FatLevel? fat}) => FoodTile(
    f,
    portion: _chosen[f.id]?.portion ?? portion,
    chosen: widget.foodOnly ? null : _chosen.containsKey(f.id),
    onTap: () => _open(f, portion, fat),
    onToggle: () => _toggle(f, portion ?? f.defaultPortion, fat),
  );

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return PopScope(
      canPop: _chosen.isEmpty,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        if (await confirm(
              context,
              title: l.discardTitle,
              body: l.discardBody,
              action: l.discard,
            ) &&
            context.mounted) {
          setState(_chosen.clear);
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted) context.pop();
          });
        }
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leadingWidth: 64,
          leading: const Center(child: BackCircle()),
          titleSpacing: 0,
          toolbarHeight: 76,
          title: Padding(
            padding: const EdgeInsets.only(right: 16),
            child: TextField(
              controller: _field,
              focusNode: _focus,
              autofocus: true,
              textInputAction: TextInputAction.search,
              onChanged: _typed,
              style: context.text.bodyLarge,
              decoration: InputDecoration(
                hintText: l.searchHint,
                hintMaxLines: 1,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: ListenableBuilder(
                  listenable: _field,
                  builder: (_, _) => _field.text.isEmpty
                      ? const SizedBox.shrink()
                      : IconButton(
                          tooltip: l.clear,
                          icon: const Icon(Icons.close_rounded),
                          onPressed: () {
                            _wait?.cancel();
                            _field.clear();
                            setState(() => _query = '');
                            _focus.requestFocus();
                          },
                        ),
                ),
              ),
            ),
          ),
        ),
        body: NavShade(
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: _query.isEmpty ? _shortcuts() : _results(),
            ),
          ),
        ),
        bottomNavigationBar: AnimatedSize(
          duration: Motion.of(context, Motion.move),
          curve: Motion.curve,
          alignment: Alignment.topCenter,
          child: _chosen.isEmpty
              ? const SizedBox(width: double.infinity)
              : _Tray(
                  _chosen.values.toList(),
                  slot: widget.slot,
                  onDone: () {
                    final items = _chosen.values.toList();
                    setState(_chosen.clear);
                    // After the frame that allows leaving again.
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (mounted) this.context.pop(items);
                    });
                  },
                ),
        ),
      ),
    );
  }

  Widget _addOwnTile() => _Row(
    onTap: _addOwn,
    leading: IconDisc(Icons.edit_outlined, color: context.palette.card),
    title: context.l.addOwnFood,
  );

  static const _padding = EdgeInsets.fromLTRB(8, 4, 8, 24);

  Widget _heading(String t) => Padding(
    padding: const EdgeInsets.fromLTRB(12, 16, 12, 4),
    child: Semantics(
      header: true,
      child: Text(t, style: context.text.titleMedium),
    ),
  );

  Widget _shortcuts() {
    final l = context.l;
    final starred = ref.watch(_favouriteFoodsProvider).value;
    final recent = ref.watch(recentFoodsProvider).value;
    final ids = {for (final f in starred ?? const <Food>[]) f.id};
    final others = [
      for (final r in recent ?? const <RecentFood>[])
        if (!ids.contains(r.food.id)) r,
    ];
    return ListView(
      padding: _padding,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      children: [
        if (ids.isNotEmpty) ...[
          _heading(l.favourites),
          for (final f in starred!) _tile(f),
        ],
        if (others.isNotEmpty) ...[
          _heading(l.recent),
          for (final r in others) _tile(r.food, portion: r.portion, fat: r.fat),
        ],
        if (recent != null && starred != null && ids.isEmpty && others.isEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
            child: Text(
              l.searchIntro,
              textAlign: TextAlign.center,
              style: context.text.bodyMedium?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
          ),
        _addOwnTile(),
      ],
    );
  }

  Widget _results() {
    final l = context.l, results = ref.watch(_resultsProvider(_query));
    return results.when(
      skipLoadingOnReload: true,
      loading: () => const Padding(
        padding: EdgeInsets.all(24),
        child: TextShimmer(lines: 4),
      ),
      error: (e, _) => Center(child: Text(l.searchFailed)),
      data: (list) => ListView.builder(
        padding: _padding,
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        itemCount: list.length + 1 + (list.isEmpty ? 1 : 0),
        itemBuilder: (context, i) {
          if (list.isEmpty && i == 0) {
            return Padding(
              padding: const EdgeInsets.all(24),
              child: Text(l.noResults(_query), textAlign: TextAlign.center),
            );
          }
          if (i >= list.length) return _addOwnTile();
          return _tile(list[i].food);
        },
      ),
    );
  }
}

/// What was chosen so far, and the button that adds it.
class _Tray extends StatelessWidget {
  const _Tray(this.items, {required this.slot, required this.onDone});

  final List<DraftItem> items;
  final MealSlot slot;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return BottomAction(
      child: Row(
        spacing: 16,
        children: [
          const SizedBox(width: 4),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.chosen(items.length), style: context.text.titleMedium),
                WithNumbers(
                  child: CountTo(
                    items.fold(0, (a, i) => a + i.nutrients.kcal),
                    format: (v) => l.kcal(fmt(v)),
                    style: context.text.bodySmall,
                  ),
                ),
              ],
            ),
          ),
          FilledButton(
            onPressed: onDone,
            child: Text(l.addTo(l.slot(slot).toLowerCase())),
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.title,
    required this.onTap,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onLongPress,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) => Pressable(
    borderRadius: Radii.field,
    scale: 0.985,
    onTap: onTap,
    onLongPress: onLongPress,
    child: ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 64),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
        child: Row(
          spacing: 12,
          children: [
            ?leading,
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  Text(title, style: context.text.labelLarge),
                  if (subtitle != null)
                    Text(subtitle!, style: context.text.bodySmall),
                ],
              ),
            ),
            ?trailing,
          ],
        ),
      ),
    ),
  );
}

class FoodTile extends ConsumerWidget {
  const FoodTile(
    this.food, {
    required this.onTap,
    super.key,
    this.portion,
    this.chosen,
    this.onToggle,
  });

  final Food food;
  final Portion? portion;

  /// Null when the row has no plus.
  final bool? chosen;
  final VoidCallback onTap;
  final VoidCallback? onToggle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, p = portion ?? food.defaultPortion;
    final hide = ref.watch(settingsProvider.select((s) => s.hideNumbers));
    return _Row(
      title: food.title,
      subtitle: [
        l.portion(p.quantity, p.unit, p.grams),
        if (!hide) l.kcal(fmt(food.per100g.forGrams(p.grams).kcal)),
        l.source(food.source),
      ].join(' · '),
      onTap: onTap,
      onLongPress: food.source == FoodSource.user
          ? () => context.push('/food/${Uri.encodeComponent(food.id)}')
          : null,
      trailing: chosen == null
          ? null
          : AddMark(
              on: chosen!,
              label: chosen!
                  ? l.quickRemove(food.title)
                  : l.quickAdd(food.title),
              onTap: onToggle!,
            ),
    );
  }
}
