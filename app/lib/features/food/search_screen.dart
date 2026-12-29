import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/db/database.dart';
import '../../core/diary.dart';
import '../../core/foods.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../core/units.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/signed_line.dart';
import '../../widgets/surfaces.dart';
import '../log/draft.dart';
import '../pictures/food_sign.dart';
import 'barcode.dart';
import 'custom_food_screen.dart';
import 'portion_sheet.dart';
import '../../widgets/pill_label.dart';
import '../../widgets/fold.dart';
import '../../widgets/whole_words.dart';

final _resultsProvider = FutureProvider.autoDispose
    .family<List<FoodMatch>, String>((ref, q) async {
      ref.watch(ownFoodsChangedProvider);
      return ref
          .watch(foodsProvider)
          .search(q, cuisines: ref.watch(settingsProvider).cuisines);
    });

/// Favourites and recent foods, each with the amount used last time.
final _shortcutsProvider =
    FutureProvider.autoDispose<
      ({List<RecentFood> starred, List<RecentFood> recent})
    >((ref) async {
      ref.watch(ownFoodsChangedProvider);
      final foods = ref.watch(foodsProvider);
      final ids = await ref.watch(favouritesProvider.future);
      final (starred, recent, own, hidden) = await (
        foods.byIds(ids),
        foods.recent(),
        foods.ownFoods(),
        foods.hiddenIds(),
      ).wait;
      final kept = {for (final f in own) f.id};
      // A deleted food is still known to the database.
      bool there(Food f) =>
          !hidden.contains(f.id) && (!_isOwn(f) || kept.contains(f.id));
      final last = {for (final r in recent) r.food.id: r};
      return (
        starred: [
          for (final f in starred)
            if (there(f))
              last[f.id] ?? (food: f, portion: f.defaultPortion, fat: null),
        ],
        recent: [
          for (final r in recent)
            if (there(r.food) && !ids.contains(r.food.id)) r,
        ],
      );
    });

/// Whether the user made this food and can change it.
bool _isOwn(Food f) => f.id.startsWith('user:');

/// What a search starts with, for the page that opens it.
class SearchSeed {
  const SearchSeed({this.onLate}) : _chosen = const {};

  const SearchSeed._again(this._chosen, this.onLate);

  /// Takes the foods when the search was left, brought back with undo and then
  /// finished. The page that opened it has stopped waiting by then.
  final void Function(List<DraftItem>)? onLate;

  final Map<String, DraftItem> _chosen;
}

/// Offline food search. Pops with the chosen items, a list of [DraftItem].
///
/// The plus on a row takes the usual amount at once, so several foods can be
/// chosen without leaving. A tap on the row asks for the amount first.
///
/// With [foodOnly] it pops with one [Food], to replace an item in review.
///
/// A [SearchSeed] can come as the extra of its route.
class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({
    super.key,
    this.query = '',
    this.foodOnly = false,
    this.slot = MealSlot.snack,
    this.logs = false,
  });

  final String query;
  final bool foodOnly;
  final MealSlot slot;

  /// Whether the chosen foods become a meal at once, without another page.
  final bool logs;

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  late final _field = TextEditingController(text: widget.query);
  late String _query = widget.query;
  final _focus = FocusNode();
  late final _seed = switch (GoRouterState.of(context).extra) {
    final SearchSeed s => s,
    _ => null,
  };
  late final _chosen = {...?_seed?._chosen};
  Timer? _wait;

  /// How often the same list was asked for in a row without an answer.
  int _tries = 1;

  /// The latest answer. It stays until the next one is there, so that the
  /// list does not flicker while someone types.
  ({String query, List<FoodMatch> list})? _shown;

  /// Packaged foods that were searched for online. The word is [_onlineFor].
  Future<void>? _asking;
  String? _onlineFor;
  List<OffProductRow> _online = const [];
  LookupProblem? _onlineProblem;

  /// The chosen foods while the tray is open. A food that is taken out keeps
  /// its row until the tray closes, so that it can go back in.
  List<DraftItem>? _tray;

  /// Chosen foods that were deleted, until undo brings them back.
  final _deleted = <String, DraftItem>{};

  @override
  void initState() {
    super.initState();
    _focus.addListener(() {
      if (_focus.hasFocus && _tray != null) setState(() => _tray = null);
    });
  }

  @override
  void dispose() {
    _wait?.cancel();
    _field.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _typed(String t) {
    _wait?.cancel();
    _wait = Timer(const Duration(milliseconds: 120), () => _ask(t.trim()));
  }

  void _ask(String t) => setState(() {
    if (t != _query) _tries = 1;
    _query = t;
  });

  void _search(String t) {
    _wait?.cancel();
    _field.value = TextEditingValue(
      text: t,
      selection: TextSelection.collapsed(offset: t.length),
    );
    _ask(t);
    _focus.requestFocus();
  }

  /// Asks Open Food Facts for this word. Only a tap does it, never typing.
  Future<void> _askOnline(String query) async {
    _focus.unfocus();
    setState(() {
      _onlineFor = query;
      _online = const [];
      _onlineProblem = null;
    });
    var found = const <OffProductRow>[];
    LookupProblem? problem;
    final asking = _asking = () async {
      try {
        found = await ref.read(productLookupProvider).search(query);
      } on LookupException catch (e) {
        problem = e.problem;
      } on Object {
        problem = LookupProblem.unavailable;
      }
    }();
    await asking;
    if (!mounted || _asking != asking) return;
    if (problem != null) Feel.stop();
    setState(() {
      _asking = null;
      _online = found;
      _onlineProblem = problem;
    });
  }

  /// A product stays on the phone once it is used, so that it is there again
  /// without a search.
  Future<void> _keep(Food f) async {
    final row = _online.where((r) => 'off:${r.barcode}' == f.id).firstOrNull;
    if (row != null) await ref.read(foodsProvider).saveProduct(row);
  }

  /// Adds with the usual amount, or takes the food out again.
  void _toggle(Food f, Portion p, FatLevel? fat) {
    _chosen.containsKey(f.id) ? Feel.takeOut() : Feel.add();
    final had = _chosen[f.id];
    setState(() {
      if (had == null) {
        _chosen[f.id] = DraftItem.pick(f, p, Origin.search, fat: fat);
        unawaited(_keep(f));
      } else {
        _chosen.remove(f.id);
      }
    });
    // Nothing is left to show, and the bar that closes the tray is gone.
    if (_chosen.isEmpty && _tray != null) return _empty({f.id: had!});
    // The next word replaces this one, so the next food can follow at once.
    if (_focus.hasFocus) {
      _field.selection = TextSelection(
        baseOffset: 0,
        extentOffset: _field.text.length,
      );
    }
  }

  Future<void> _open(Food f, [Portion? p, FatLevel? fat]) async {
    if (widget.foodOnly) {
      await _keep(f);
      if (mounted) context.pop(f);
      return;
    }
    final l = context.l, had = _chosen[f.id];
    final r = await showPortionSheet(
      context,
      f,
      initial: had?.portion ?? p,
      fat: had?.fat ?? fat,
      action: had != null
          ? l.done
          : _chosen.isEmpty
          ? l.addTo(l.slot(widget.slot).toLowerCase())
          : null,
      saves: widget.logs && _chosen.isEmpty,
    );
    if (r == null || !mounted) return;
    await _keep(f);
    if (!mounted) return;
    final item = DraftItem.pick(f, r.$1, Origin.search, fat: r.$2);
    // One food needs no second confirmation.
    if (_chosen.isEmpty) return _leave([item]);
    setState(() => _chosen[f.id] = item);
  }

  void _leave(List<DraftItem> items) {
    setState(() {
      _chosen.clear();
      _tray = null;
    });
    // After the frame that allows leaving again.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.pop(items);
    });
  }

  /// Takes [had] out, with a way back.
  void _empty(Map<String, DraftItem> had) {
    setState(() {
      _chosen.clear();
      _tray = null;
    });
    showMessage(
      context,
      context.l.takenOut(had.length),
      action: MessageAction(
        label: context.l.undo,
        onPressed: () {
          if (mounted) setState(() => _chosen.addAll({...had, ..._chosen}));
        },
      ),
    );
  }

  /// Back closes the tray. Without a place for the foods it empties it first.
  void _back() {
    if (_tray != null) return setState(() => _tray = null);
    Feel.gone();
    _empty({..._chosen});
  }

  /// Gets foods that are chosen after this page was left and brought back.
  late final _late = _seed?.onLate ?? (widget.logs ? _logger() : null);

  /// Makes a meal, without the page that asked for the foods.
  void Function(List<DraftItem>) _logger() {
    final app = ProviderScope.containerOf(context, listen: false);
    final navigator = Navigator.of(context), l = context.l, slot = widget.slot;
    return (items) async {
      final diary = app.read(diaryProvider);
      final day = app.read(selectedDayProvider);
      final draft = MealDraft.empty(day, slot).copyWith(items: items);
      await diary.save(draft.toMeal());
      Feel.success();
      if (!navigator.mounted) return;
      showMessage(
        navigator.context,
        switch (items) {
          [final i] => l.added(l.food(i.food!)),
          _ => l.addedMany(items.length),
        },
        action: MessageAction(
          label: l.undo,
          onPressed: () => diary.delete(draft.id),
        ),
      );
    };
  }

  /// Leaving never asks. The way back is in the message.
  void _left() {
    final had = {..._chosen}, use = _late;
    if (had.isEmpty || use == null) return;
    final router = GoRouter.of(context), l = context.l;
    final page = Uri(
      path: '/search',
      queryParameters: {
        'slot': widget.slot.name,
        'q': _query,
        if (widget.logs) 'logs': '1',
      },
    );
    final text = widget.logs ? l.mealNotSaved : l.foodsNotAdded(had.length);
    // This page is on its way out, maybe in the middle of a build.
    final navigator = Navigator.of(context);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!navigator.mounted) return;
      showMessage(
        navigator.context,
        text,
        action: MessageAction(
          label: l.undo,
          onPressed: () async {
            final items = await router.push<List<DraftItem>>(
              '$page',
              extra: SearchSeed._again(had, use),
            );
            if (items != null && items.isNotEmpty) use(items);
          },
        ),
      );
    });
  }

  Future<void> _addOwn() async {
    void use(Food f) {
      if (mounted) unawaited(_open(f));
    }

    final f = await context.push<Food>(
      '/food/new',
      extra: FoodSeed(name: _query, onLate: use),
    );
    if (f != null) use(f);
  }

  void _editOwn(Food f) =>
      context.push('/food/${Uri.encodeComponent(f.id)}/edit').ignore();

  /// Keeps what was chosen in step with a food that was changed, deleted or
  /// brought back.
  Future<void> _ownChanged(String id) async {
    final own = await ref.read(foodsProvider).ownFoods();
    if (!mounted) return;
    final food = own.where((f) => f.id == id).firstOrNull;
    setState(() {
      final tray = _tray, had = _chosen[id];
      if (food == null) {
        if (_chosen.remove(id) != null) _deleted[id] = had!;
        tray?.removeWhere((i) => i.food!.id == id);
        if (tray != null && tray.isEmpty) _tray = null;
        return;
      }
      final back = _deleted.remove(id);
      if (had != null) {
        _chosen[id] = had.withFood(food);
      } else if (back != null) {
        _chosen[id] = back;
        tray?.add(back);
      }
    });
  }

  Widget _tile(Food f, {Portion? portion, FatLevel? fat, bool tagged = true}) {
    final had = _chosen[f.id], p = had?.portion ?? portion ?? f.defaultPortion;
    return Padding(
      padding: const EdgeInsets.only(bottom: Gap.x4),
      child: _FoodRow(
        had?.food ?? f,
        portion: p,
        fat: had?.fat ?? fat,
        chosen: widget.foodOnly ? null : had != null,
        tagged: tagged,
        onTap: () => _open(f, p, fat),
        onToggle: () => _toggle(f, p, fat),
        onEdit: _isOwn(f) && !widget.foodOnly ? () => _editOwn(f) : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tray = _tray;
    ref.listen(ownFoodsChangedProvider, (_, now) => _ownChanged(now.id));
    // On a tablet the bar is as wide as the page below it.
    final edge = math.max(0.0, (MediaQuery.sizeOf(context).width - 600) / 2);
    return PopScope(
      canPop: tray == null && (_chosen.isEmpty || _late != null),
      onPopInvokedWithResult: (didPop, _) => didPop ? _left() : _back(),
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leadingWidth: edge + Gap.page + CircleButton.area,
          leading: Padding(
            padding: EdgeInsetsDirectional.only(start: edge + Gap.x13),
            child: const Center(child: BackCircle()),
          ),
          titleSpacing: Gap.x7,
          toolbarHeight: Gap.x80,
          title: Padding(
            padding: EdgeInsetsDirectional.only(end: edge + Gap.page - Gap.x7),
            child: LayoutBuilder(
              builder: (_, box) => _searchField(box.maxWidth),
            ),
          ),
        ),
        body: NavShade(
          child: AnimatedSwitcher(
            duration: Motion.of(context, Motion.quick),
            child: KeyedSubtree(
              key: ValueKey((tray != null, _query.isEmpty)),
              child: tray != null
                  ? _list([
                      SectionTitle(context.l.chosenFoods, top: Gap.x9),
                      for (final i in tray)
                        _tile(i.food!, portion: i.portion, fat: i.fat),
                    ])
                  : _query.isEmpty
                  ? _shortcuts()
                  : _results(),
            ),
          ),
        ),
        bottomNavigationBar: Fold(
          child: _chosen.isEmpty
              ? null
              : _Tray(
                  _chosen.values.toList(),
                  slot: widget.slot,
                  logs: widget.logs,
                  open: tray != null,
                  onToggle: () {
                    _focus.unfocus();
                    setState(
                      () =>
                          _tray = tray == null ? _chosen.values.toList() : null,
                    );
                  },
                  onDone: () => _leave(_chosen.values.toList()),
                ),
        ),
      ),
    );
  }

  Widget _searchField(double width) => TextField(
    controller: _field,
    focusNode: _focus,
    // With a word already in it, the answers matter more than the keyboard.
    autofocus: widget.query.isEmpty,
    textInputAction: TextInputAction.search,
    onChanged: _typed,
    style: context.text.bodyLarge?.copyWith(height: 1.25),
    decoration: InputDecoration(
      // The long hint does not always fit between the two signs.
      hint: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: AlignmentDirectional.centerStart,
        child: Text(
          textSize(
                    context,
                    context.l.searchHint,
                    context.text.bodyLarge!,
                  ).width >
                  width - 2 * Gap.x55
              ? context.l.search
              : context.l.searchHint,
        ),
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
                onPressed: () => _search(''),
              ),
      ),
    ),
  );

  Widget _addOwnRow() => Padding(
    padding: const EdgeInsets.only(top: Gap.x18),
    child: RowTile(
      roomy: true,
      icon: AppIcons.edit,
      title: context.l.addOwnFood,
      onTap: _addOwn,
    ),
  );

  /// Packaged foods from the internet: the way to them, then what was found.
  List<Widget> _packaged(String query, [List<FoodMatch> above = const []]) {
    final l = context.l;
    final s = ref.watch(settingsProvider);
    if (!s.barcodeLookup || !s.foodSources.has(FoodSource.off)) return const [];
    if (_onlineFor != query) {
      return [
        Padding(
          padding: const EdgeInsets.only(top: Gap.x18),
          child: RowTile(
            icon: context.largeText ? null : AppIcons.globe,
            title: l.searchPackaged,
            note: l.searchPackagedNote,
            onTap: () => _askOnline(query),
          ),
        ),
      ];
    }
    final here = {for (final m in above) m.food.id};
    final found = [
      for (final r in _online)
        if (!here.contains('off:${r.barcode}')) r.toFood(),
    ];
    final problem = _onlineProblem;
    return [
      SectionTitle(l.sourceTitle(FoodSource.off), top: Gap.x31),
      if (_asking != null)
        Semantics(
          liveRegion: true,
          label: l.searching,
          child: const TextShimmer(),
        )
      else if (problem != null) ...[
        ProblemLine(switch (problem) {
          LookupProblem.offline => l.failedNetwork,
          LookupProblem.busy => l.packagedBusy,
          _ => l.barcodeUnavailable,
        }),
        const SizedBox(height: Gap.x9),
        OutlinedButton(
          onPressed: () => _askOnline(query),
          child: Text(l.tryAgain),
        ),
      ] else if (found.isEmpty)
        Semantics(
          liveRegion: true,
          child: Text(l.packagedNone(query), style: context.text.bodyMedium),
        )
      else
        for (final f in found) _tile(f, tagged: false),
    ];
  }

  Widget _list(List<Widget> children, {Key? key}) =>
      PageBody(key: key, top: Gap.x4, children: children);

  Widget _shortcuts() {
    final l = context.l, s = ref.watch(_shortcutsProvider);
    if (s.hasError && !s.isLoading) {
      return _failed(
        l.shortcutsFailed,
        () => ref
          ..invalidate(favouritesProvider)
          ..invalidate(_shortcutsProvider),
      );
    }
    if (!s.hasValue) return const _Waiting();
    if (!s.isLoading) _tries = 1;
    final starred = s.value?.starred ?? const [];
    final recent = s.value?.recent ?? const [];
    return _list([
      if (starred.isNotEmpty) ...[
        SectionTitle(l.favourites, top: Gap.x9),
        for (final r in starred) _tile(r.food, portion: r.portion, fat: r.fat),
      ],
      if (recent.isNotEmpty) ...[
        SectionTitle(l.recent, top: starred.isEmpty ? Gap.x9 : Gap.x42),
        for (final r in recent) _tile(r.food, portion: r.portion, fat: r.fat),
      ],
      if (starred.isEmpty && recent.isEmpty) _Languages(onPick: _search),
      _addOwnRow(),
    ]);
  }

  Widget _results() {
    final l = context.l, results = ref.watch(_resultsProvider(_query));
    if (results.hasError && !results.isLoading) {
      return _failed(
        l.searchFailed,
        () => ref.invalidate(_resultsProvider(_query)),
      );
    }
    if (results.value case final list?) {
      _shown = (query: _query, list: list);
      if (!results.isLoading) _tries = 1;
    }
    final shown = _shown;
    if (shown == null) return _Told(l.searching, child: const _Waiting());
    if (shown.list.isEmpty) return _none(shown.query);
    return _Told(
      l.foodsFound(shown.list.length, shown.query),
      child: _found(shown.query, shown.list),
    );
  }

  /// In place of a list that did not load. The next try starts with an empty
  /// page, so that it can be seen.
  Widget _failed(String problem, VoidCallback onRetry) => _list([
    const SizedBox(height: Gap.x9),
    Appear(
      key: ValueKey(_tries),
      child: Semantics(
        container: true,
        liveRegion: true,
        child: AskBox.problem(
          context.l.again(_tries, problem),
          actions: [
            FilledButton(
              onPressed: () {
                setState(() {
                  _tries++;
                  _shown = null;
                });
                onRetry();
              },
              child: Text(context.l.tryAgain),
            ),
            OutlinedButton(
              onPressed: _addOwn,
              child: Text(context.l.addOwnFood, textAlign: TextAlign.center),
            ),
          ],
        ),
      ),
    ),
  ]);

  Widget _found(String query, List<FoodMatch> list) {
    final packaged = _packaged(query, list);
    final after = [
      ...packaged,
      _addOwnRow(),
      Padding(
        padding: const EdgeInsets.only(top: Gap.x18),
        child: Text(context.l.dishesNote, style: context.text.bodySmall),
      ),
    ];
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: ListView.builder(
          // A new word starts at the top again.
          key: ValueKey(query),
          padding: EdgeInsets.fromLTRB(
            Gap.page,
            Gap.x4,
            Gap.page,
            Gap.x31 + MediaQuery.paddingOf(context).bottom,
          ),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          itemCount: list.length + after.length,
          itemBuilder: (context, i) =>
              i < list.length ? _tile(list[i].food) : after[i - list.length],
        ),
      ),
    );
  }

  Widget _none(String query) {
    final l = context.l;
    return _list([
      const SizedBox(height: Gap.x18),
      Semantics(
        header: true,
        liveRegion: true,
        child: Text(
          l.noResults(query),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: context.text.headlineLarge,
        ),
      ),
      const SizedBox(height: Gap.x13),
      Text(l.noResultsBody, style: context.text.bodyMedium),
      const SizedBox(height: Gap.x26),
      FilledButton(
        onPressed: _addOwn,
        child: PillLabel(AppIcons.edit, l.addOwnFood),
      ),
      ..._packaged(query),
    ]);
  }
}

/// A screen reader hears [text] each time it changes. It takes no room.
class _Told extends StatelessWidget {
  const _Told(this.text, {required this.child});

  final String text;
  final Widget child;

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      Positioned(
        top: 0,
        left: 0,
        right: 0,
        height: Gap.x4,
        child: Semantics(container: true, liveRegion: true, label: text),
      ),
      child,
    ],
  );
}

/// For someone with no foods yet: one word in three languages to try.
class _Languages extends StatelessWidget {
  const _Languages({required this.onPick});

  final void Function(String) onPick;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: Gap.x18),
        WholeWords(l.searchAnyLanguage, style: context.text.headlineLarge),
        const SizedBox(height: Gap.x13),
        Text(l.searchAnyLanguageBody, style: context.text.bodyMedium),
        const SizedBox(height: Gap.x18),
        // Three share the width, so their text grows only a little.
        MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.1,
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: Gap.x9,
              children: [
                for (final (word, color) in [
                  (l.tryEnglish, Hue.yellow),
                  (l.tryMalayalam, Hue.pink),
                  (l.tryHindi, Hue.blue),
                ])
                  Expanded(
                    child: Semantics(
                      button: true,
                      child: Sticker(
                        color: color,
                        padding: const EdgeInsets.symmetric(
                          horizontal: Gap.x9,
                          vertical: Gap.x26,
                        ),
                        onTap: () => onPick(word),
                        child: Center(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              word,
                              style: context.text.headlineSmall,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Empty rows while the first answer is on its way. An answer that comes at
/// once shows none of this.
class _Waiting extends StatelessWidget {
  const _Waiting();

  @override
  Widget build(BuildContext context) => PageBody(
    top: Gap.x4,
    children: [
      for (var i = 0; i < 5; i++)
        Appear(
          index: 4,
          child: Container(
            margin: const EdgeInsets.only(bottom: Gap.x4),
            padding: const EdgeInsets.all(Gap.x18),
            decoration: const BoxDecoration(
              color: Hue.bone,
              borderRadius: Radii.card,
            ),
            child: const TextShimmer(lines: 2, color: Hue.white),
          ),
        ),
    ],
  );
}

/// What was chosen so far, and the button that logs it. A tap on the count
/// shows the foods.
class _Tray extends StatelessWidget {
  const _Tray(
    this.items, {
    required this.slot,
    required this.logs,
    required this.open,
    required this.onToggle,
    required this.onDone,
  });

  final List<DraftItem> items;
  final MealSlot slot;

  /// Whether the button makes the meal, which turns it green.
  final bool logs;
  final bool open;
  final VoidCallback onToggle;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final l = context.l, large = context.largeText;
    final count = Semantics(
      button: true,
      expanded: open,
      onTapHint: l.showChosen,
      child: Pressable(
        borderRadius: Radii.nav,
        onTap: onToggle,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            heightFactor: 1,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Flex(
                direction: large ? Axis.horizontal : Axis.vertical,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: large
                    ? CrossAxisAlignment.center
                    : CrossAxisAlignment.start,
                spacing: large ? Gap.x13 : 0,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: Gap.x4,
                    children: [
                      Text(
                        l.chosen(items.length),
                        style: context.text.titleMedium,
                      ),
                      Icon(
                        open ? AppIcons.expand : AppIcons.collapse,
                        size: 18,
                      ),
                    ],
                  ),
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
          ),
        ),
      ),
    );
    final name = l.addTo(l.slot(slot).toLowerCase());
    // Kept on one line, so that the list above keeps its place.
    final done = MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.25,
      child: logs
          ? ActionPill(icon: AppIcons.add, label: name, onPressed: onDone)
          : FilledButton(
              onPressed: onDone,
              child: PillLabel(AppIcons.add, name),
            ),
    );
    return BottomAction(
      child: LayoutBuilder(
        builder: (context, box) {
          double wide(String s) =>
              textSize(context, s, context.text.titleMedium!).width;
          // Some languages have long words for both.
          final needs =
              wide(l.chosen(items.length)) + Gap.x4 + 18 + Gap.x13 + 80;
          return large || needs + wide(name) > box.maxWidth
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: Gap.x4,
                  children: [count, done],
                )
              : Row(
                  spacing: Gap.x13,
                  children: [
                    Expanded(child: count),
                    done,
                  ],
                );
        },
      ),
    );
  }
}

/// One food: name and amount on the left, the kcal in a column of their own,
/// and the plus. A chosen row turns white with a black line.
class _FoodRow extends ConsumerWidget {
  const _FoodRow(
    this.food, {
    required this.portion,
    required this.fat,
    required this.chosen,
    required this.onTap,
    required this.onToggle,
    required this.onEdit,
    this.tagged = true,
  });

  final Food food;
  final Portion portion;
  final FatLevel? fat;

  /// False below a heading that already names the source.
  final bool tagged;

  /// Null when the row has no plus.
  final bool? chosen;
  final VoidCallback onTap;
  final VoidCallback onToggle;

  /// Null for foods that cannot be changed.
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, on = chosen ?? false, large = context.largeText;
    final hide = ref.watch(settingsProvider.select((s) => s.hideNumbers));
    final kcal = fmt(calculate(food, portion.grams, fat: fat).kcal);
    final tag = switch (food.source) {
      FoodSource.user => l.tagYours,
      FoodSource.aiEstimate => l.sourceAi,
      FoodSource.off => tagged ? l.packagedFoods : null,
      FoodSource.usda || FoodSource.uk || FoodSource.recipe => null,
    };
    return Semantics(
      button: true,
      onTapHint: chosen == null ? null : l.chooseAmount,
      child: Pressable(
        shape: RoundedRectangleBorder(
          borderRadius: Radii.card,
          side: on ? hairline : BorderSide.none,
        ),
        color: on ? Hue.white : Hue.bone,
        scale: 0.985,
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 66),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(
              Gap.x18,
              0,
              chosen == null ? Gap.x18 : Gap.x7,
              0,
            ),
            child: Row(
              spacing: Gap.x9,
              children: [
                if (context.wide)
                  // The name starts where it does in the other rows.
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: Gap.x4),
                    child: FoodSign(id: food.id, name: food.name),
                  ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      top: Gap.x13,
                      bottom: tag == null || onEdit == null
                          ? Gap.x13
                          : large
                          ? Gap.x7
                          : 0,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: Gap.x4,
                      children: [
                        // Never cut: raw and cooked differ in the last word.
                        Text(l.food(food), style: context.text.titleMedium),
                        if (large && !hide)
                          Text(l.kcal(kcal), style: context.text.bodyMedium),
                        Text(
                          l.portion(
                            context.units,
                            portion.quantity,
                            portion.unit,
                            portion.grams,
                          ),
                          style: context.text.bodySmall,
                        ),
                        if (tag != null) _tag(context, tag),
                      ],
                    ),
                  ),
                ),
                if (!large && !hide)
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    spacing: Gap.x4,
                    children: [
                      Text(
                        kcal,
                        style: context.text.titleMedium?.copyWith(
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                      Text(l.kcalUnit, style: context.text.bodySmall),
                    ],
                  ),
                if (chosen != null)
                  AddMark(
                    on: on,
                    label: on
                        ? l.quickRemove(l.food(food))
                        : l.quickAdd(l.food(food)),
                    onTap: onToggle,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _tag(BuildContext context, String text) => onEdit == null
      ? Tag(text)
      : Semantics(
          container: true,
          button: true,
          label: context.l.editNamed(context.l.food(food)),
          excludeSemantics: true,
          onTap: onEdit,
          child: InkWell(
            borderRadius: Radii.tag,
            onTap: onEdit,
            child: SizedBox(
              height: 48,
              child: Center(
                widthFactor: 1,
                child: Tag(text, icon: AppIcons.edit),
              ),
            ),
          ),
        );
}
