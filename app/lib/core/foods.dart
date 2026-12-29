import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:food_core/food_core.dart';
import 'package:meta/meta.dart';
import 'package:uuid/uuid.dart';

import 'db/database.dart';
import 'diary.dart' show MealSlot, dayKey;
import 'food_sources.dart';

/// A food and how it was logged last time.
typedef RecentFood = ({Food food, Portion portion, FatLevel? fat});

/// A picture that someone chose for a food.
@immutable
class ChosenPicture {
  const ChosenPicture({
    required this.foodId,
    required this.own,
    required this.picture,
    required this.changed,
  });

  final String foodId;

  /// Whether it is a photo of their own, which is stored in the diary.
  final bool own;

  /// One of the pictures of the app. Null with [own], or to show only the sign.
  final String? picture;
  final DateTime changed;

  @override
  bool operator ==(Object other) =>
      other is ChosenPicture &&
      other.foodId == foodId &&
      other.own == own &&
      other.picture == picture &&
      other.changed == changed;

  @override
  int get hashCode => Object.hash(foodId, own, picture, changed);
}

/// Entries and meals as they were before [FoodRepository.updateMeals].
typedef OldMeals = ({List<MealEntryRow> entries, List<MealRow> meals});

/// The picture and the kind of every food of the food database.
Future<Map<String, ({String? picture, bool similar, FoodKind? kind})>>
foodLooks(PackDatabase pack) async => {
  for (final r
      in await pack
          .customSelect('SELECT id, picture, near, kind FROM foods')
          .get())
    r.read<String>('id'): (
      picture: r.readNullable<String>('picture'),
      similar: r.read<int>('near') == 1,
      kind: FoodRepository._kinds[r.read<String>('kind')],
    ),
};

/// Finds foods in the bundled database, the user's own foods and scanned
/// products. Everything here works offline.
class FoodRepository {
  FoodRepository(this._db, this._pack, {this.sources = const FoodSources()});

  final AppDatabase _db;
  final PackDatabase _pack;
  final FoodSources sources;

  Future<Map<String, String>> packInfo() async => {
    for (final r in await _pack.customSelect('SELECT * FROM meta').get())
      r.read<String>('key'): r.read<String>('value'),
  };

  /// How many foods each source has, with those that are switched off.
  Future<Map<FoodSource, int>> counts() async {
    Future<int> count(DatabaseConnectionUser db, String from) => db
        .customSelect('SELECT count(*) AS n FROM $from')
        .map((r) => r.read<int>('n'))
        .getSingle();
    return {
      FoodSource.user: await count(
        _db,
        "custom_foods WHERE archived = 0 AND id LIKE 'user:%'",
      ),
      for (final r
          in await _pack
              .customSelect(
                'SELECT source, count(*) AS n FROM foods GROUP BY source',
              )
              .get())
        FoodSource.parse(r.read<String>('source')): r.read<int>('n'),
      FoodSource.off: await count(_db, 'off_products'),
    };
  }

  /// Foods whose names fit [query], the best first. A food that several sources
  /// have comes once, from the source that the user put first.
  Future<List<FoodMatch>> search(
    String query, {
    Set<String> cuisines = const {},
    int limit = 30,
  }) async {
    if (normalise(query).isEmpty) return const [];
    final (pack, mine, context, twins) = await (
      _packCandidates(query),
      _mine(),
      _rankContext(cuisines),
      _twins,
    ).wait;
    final ranked = rank(
      query,
      [
        ...mine.foods,
        for (final f in pack)
          if (!mine.touched.contains(f.id)) f,
      ],
      context: context,
      limit: limit * 3,
    );
    Iterable<Food> pair(String same) => [
      for (final f in twins[same] ?? const <Food>[])
        if (!mine.touched.contains(f.id)) f,
      ...mine.foods.where((f) => f.same == same),
    ];
    return _once(ranked, pair).take(limit).toList();
  }

  /// Leaves one of each food, at the place of the best match.
  List<FoodMatch> _once(
    List<FoodMatch> ranked,
    Iterable<Food> Function(String same) pair,
  ) {
    final out = <FoodMatch>[], at = <String, int>{};
    for (final m in ranked) {
      final f = m.food;
      if (_isOwn(f) || f.source == FoodSource.off) {
        // Two of these with one name are two foods. But an own food replaces
        // one of the database with the same name.
        if (_isOwn(f)) at.putIfAbsent(_nameKey(f), () => out.length);
        out.add(m);
        continue;
      }
      final keys = {_nameKey(f), ?f.same};
      final seen = keys.map((k) => at[k]).nonNulls.firstOrNull;
      if (seen == null) {
        for (final k in keys) {
          at[k] = out.length;
        }
        out.add(m);
        continue;
      }
      for (final k in keys) {
        at.putIfAbsent(k, () => seen);
      }
      if (_better(f, out[seen].food)) out[seen] = m;
    }
    return [
      for (final m in out)
        if (m.food.same case final same?)
          FoodMatch(
            pair(same).fold(m.food, (a, b) => _better(b, a) ? b : a),
            m.score,
            exact: m.exact,
          )
        else
          m,
    ];
  }

  static bool _isOwn(Food f) => f.id.startsWith('user:');

  static String _nameKey(Food f) =>
      'name:${f.title.toLowerCase().replaceAll(', nfs', '')}';

  /// What the user changed is what they want to see. Else their order decides.
  bool _better(Food a, Food b) {
    if (_isOwn(b)) return false;
    if (a.edited != b.edited) return a.edited;
    return sources.place(a.source) < sources.place(b.source);
  }

  /// The pairs of the food database, without those that are switched off.
  late final Future<Map<String, List<Food>>> _twins = () async {
    final out = <String, List<Food>>{};
    for (final f in await _packFoods('same IS NOT NULL')) {
      if (sources.has(f.source)) (out[f.same!] ??= []).add(f);
    }
    return out;
  }();

  Future<Food?> byId(String id) async {
    final own = await _row(id), original = await unchanged(id);
    if (own == null) return original;
    return _asEdited(own, original);
  }

  Future<CustomFoodRow?> _row(String id) => (_db.select(
    _db.customFoods,
  )..where((t) => t.id.equals(id))).getSingleOrNull();

  /// The food without the user's changes. Null for a food of their own.
  Future<Food?> unchanged(String id) async {
    if (id.startsWith('user:')) return null;
    if (id.startsWith('off:')) {
      return (await product(id.substring(4)))?.toFood();
    }
    return (await _packFoods('id = ?', [Variable(id)])).firstOrNull;
  }

  Food _asEdited(CustomFoodRow row, Food? original) {
    final mine = row.toFood(_servings(row.servingsJson));
    if (original == null) return mine;
    return _differs(mine, original) ? original.editedAs(mine) : original;
  }

  /// False when [a] was only hidden, never changed.
  static bool _differs(Food a, Food b) {
    // The numbers are stored as they were typed, so a small gap is a change.
    List<Object?> all(Food f) => [
      f.name,
      f.brand,
      f.per100g.kcal,
      f.per100g.protein,
      f.per100g.carbs,
      f.per100g.fat,
      f.per100g.fiber,
      f.per100g.sugar,
      f.per100g.satFat,
      f.per100g.sodiumMg,
      f.kind,
      for (final s in f.servings) ...[s.unit, s.grams],
    ];
    final x = all(a), y = all(b);
    return x.length != y.length ||
        [for (final (i, v) in x.indexed) v == y[i]].contains(false);
  }

  Future<List<Food>> byIds(Iterable<String> ids) async => [
    for (final f in await Future.wait(ids.map(byId))) ?f,
  ];

  /// The user's own foods and scanned products.
  Future<List<Food>> ownFoods() async => [
    for (final f in (await _mine()).foods)
      if (_isOwn(f) || f.source == FoodSource.off) f,
  ];

  /// All that lives in the diary: own foods, scanned products and changed
  /// foods. Hidden ones are only in `touched`, which has the IDs of all foods
  /// whose original must not be shown.
  Future<({List<Food> foods, Set<String> touched, Set<String> hidden})>
  _mine() async {
    final (rows, scanned) = await (
      _db.select(_db.customFoods).get(),
      _db.select(_db.offProducts).get(),
    ).wait;
    final products = {for (final r in scanned) 'off:${r.barcode}': r.toFood()};
    final changed = [
      for (final r in rows)
        if (r.id.startsWith(RegExp('usda:|uk:|recipe:'))) r.id,
    ];
    final originals = {
      ...products,
      if (changed.isNotEmpty)
        for (final f in await _packFoods(
          'id IN (${List.filled(changed.length, '?').join(',')})',
          [for (final id in changed) Variable(id)],
        ))
          f.id: f,
    };
    final touched = {for (final r in rows) r.id};
    return (
      foods: [
        for (final r in rows)
          if (!r.archived)
            if (_asEdited(r, originals[r.id]) case final f
                when _isOwn(f) || sources.has(f.source))
              f,
        if (sources.has(FoodSource.off))
          for (final p in products.values)
            if (!touched.contains(p.id)) p,
      ],
      touched: touched,
      hidden: {
        for (final r in rows)
          if (r.archived) r.id,
      },
    );
  }

  /// Everything, for the list of all foods. These have no other names and no
  /// household measures, which [byId] has. The hidden ones come apart.
  Future<({List<Food> foods, List<Food> hidden})> everything() async {
    final mine = await _mine(), out = <Food>[], step = 4000;
    // In parts, so that a slow phone can draw in between.
    for (var from = 0; ; from += step) {
      final rows = await _pack
          .customSelect(
            'SELECT rowid AS rid, * FROM foods '
            'WHERE rowid > ? AND rowid <= ?',
            variables: [Variable(from), Variable(from + step)],
          )
          .get();
      if (rows.isEmpty) break;
      out.addAll([
        for (final r in rows)
          if (FoodSource.parse(r.read<String>('source')) case final source
              when sources.has(source) &&
                  !mine.touched.contains(r.read<String>('id')))
            _toFood(r, source),
      ]);
    }
    return (foods: [...mine.foods, ...out], hidden: await byIds(mine.hidden));
  }

  /// The IDs of all foods of the food database that have every word of [query]
  /// in one of their names.
  Future<Set<String>> named(String query) async {
    final typed = normalise(query);
    if (typed.isEmpty) return const {};
    final match = [
      for (final w in typed.split(' '))
        '(${{w, foldSpelling(w)}.where((v) => v.isNotEmpty).map((v) => '"$v"*').join(' OR ')})',
    ].join(' AND ');
    final rows = await _pack
        .customSelect(
          'SELECT id FROM foods WHERE rowid IN '
          '(SELECT rowid FROM words WHERE words MATCH ?)',
          variables: [Variable(match)],
        )
        .get();
    return {for (final r in rows) r.read<String>('id')};
  }

  /// All dishes with a recipe, for Quick match and speech hints.
  Future<List<Food>> dishes() async {
    if (!sources.has(FoodSource.recipe)) return const [];
    final mine = await _mine();
    return [
      for (final f in mine.foods)
        if (f.source == FoodSource.recipe) f,
      for (final f in await _packFoods("source = 'recipe'"))
        if (!mine.touched.contains(f.id)) f,
    ];
  }

  /// Stores an own food, or the changes to one of the database under its ID.
  Future<Food> saveCustom({
    required String name,
    required Nutrients per100g,
    required List<Serving> servings,
    String? id,
    String? brand,
    FoodKind? kind,
    FoodSource source = FoodSource.user,
  }) async {
    final row = CustomFoodRow(
      id: id ?? 'user:${const Uuid().v4()}',
      source: source.name,
      name: name.trim(),
      brand: brand == null || brand.trim().isEmpty ? null : brand.trim(),
      servingsJson: jsonEncode([for (final s in servings) s.toJson()]),
      // Changing a hidden food does not bring it back.
      archived: id != null && await isHidden(id),
      updatedAt: DateTime.now(),
      kind: kind?.name,
      kcal: per100g.kcal,
      protein: per100g.protein,
      carbs: per100g.carbs,
      fat: per100g.fat,
      fiber: per100g.fiber,
      sugar: per100g.sugar,
      satFat: per100g.satFat,
      sodiumMg: per100g.sodiumMg,
    );
    final original = await unchanged(row.id);
    final food = _asEdited(row, original);
    if (original != null && !food.edited && !row.archived) {
      // Everything is as it was, so there is nothing to keep.
      await restoreOriginal(row.id);
      return original;
    }
    // With false, an emptied value replaces the old one.
    await _db
        .into(_db.customFoods)
        .insertOnConflictUpdate(row.toCompanion(false));
    return food;
  }

  /// Forgets the changes to a food of the database, and shows it again.
  Future<void> restoreOriginal(String id) =>
      (_db.delete(_db.customFoods)..where((t) => t.id.equals(id))).go();

  /// The stored changes, to bring them back after [restoreOriginal].
  Future<CustomFoodRow?> changes(String id) => _row(id);

  Future<void> putBack(CustomFoodRow row) =>
      _db.into(_db.customFoods).insertOnConflictUpdate(row.toCompanion(false));

  /// Hides a food from every list and search. Logged meals keep their own copy.
  Future<void> archive(String id) async {
    if (await _row(id) == null) {
      final f = await unchanged(id);
      if (f == null) return;
      await putBack(
        CustomFoodRow(
          id: id,
          source: f.source.name,
          name: f.name,
          brand: f.brand,
          servingsJson: jsonEncode([for (final s in f.servings) s.toJson()]),
          archived: true,
          updatedAt: DateTime.now(),
          kind: f.ownKind?.name,
          kcal: f.per100g.kcal,
          protein: f.per100g.protein,
          carbs: f.per100g.carbs,
          fat: f.per100g.fat,
          fiber: f.per100g.fiber,
          sugar: f.per100g.sugar,
          satFat: f.per100g.satFat,
          sodiumMg: f.per100g.sodiumMg,
        ),
      );
      return;
    }
    await _setArchived(id, true);
  }

  /// Shows a hidden food again, with the changes it had.
  Future<void> unhide(String id) async {
    final row = await _row(id), original = await unchanged(id);
    if (row == null) return;
    if (original != null && !_asEdited(row, original).edited) {
      await restoreOriginal(id);
    } else {
      await _setArchived(id, false);
    }
  }

  Future<void> _setArchived(String id, bool v) =>
      (_db.update(_db.customFoods)..where((t) => t.id.equals(id))).write(
        CustomFoodsCompanion(
          archived: Value(v),
          updatedAt: Value(DateTime.now()),
        ),
      );

  /// The foods that no list and no search shows.
  Future<Set<String>> hiddenIds() async => {
    for (final r in await (_db.select(
      _db.customFoods,
    )..where((t) => t.archived.equals(true))).get())
      r.id,
  };

  Future<bool> isHidden(String id) async => (await _row(id))?.archived ?? false;

  /// In how many meals [food] is with other numbers than it has now.
  Future<int> outdatedMeals(Food food) async =>
      {for (final e in await _outdated(food)) e.mealId}.length;

  Future<List<MealEntryRow>> _outdated(Food food) async => [
    for (final e in await (_db.select(
      _db.mealEntries,
    )..where((t) => t.foodId.equals(food.id))).get())
      if (!_close(e.nutrients, _now(food, e))) e,
  ];

  static Nutrients _now(Food food, MealEntryRow e) => calculate(
    food,
    e.grams,
    fat: FatLevel.values.where((f) => f.name == e.fatLevel).firstOrNull,
  );

  static bool _close(Nutrients a, Nutrients b) {
    bool near(double? x, double? y) =>
        x == null || y == null ? x == y : (x - y).abs() < 0.05;
    return near(a.kcal, b.kcal) &&
        near(a.protein, b.protein) &&
        near(a.carbs, b.carbs) &&
        near(a.fat, b.fat) &&
        near(a.fiber, b.fiber) &&
        near(a.sugar, b.sugar) &&
        near(a.satFat, b.satFat) &&
        near(a.sodiumMg, b.sodiumMg);
  }

  /// Works out all meals with [food] again from their grams and their oil.
  /// Their summaries go, because they speak of the old numbers.
  Future<OldMeals> updateMeals(Food food) => _db.transaction(() async {
    final entries = await _outdated(food);
    final ids = {for (final e in entries) e.mealId};
    final meals = await (_db.select(
      _db.meals,
    )..where((t) => t.id.isIn(ids))).get();
    final now = DateTime.now();
    await _db.batch((b) {
      for (final e in entries) {
        final n = _now(food, e);
        b.update(
          _db.mealEntries,
          MealEntriesCompanion(
            foodName: Value(food.title),
            kcal: Value(n.kcal),
            protein: Value(n.protein),
            carbs: Value(n.carbs),
            fat: Value(n.fat),
            fiber: Value(n.fiber),
            sugar: Value(n.sugar),
            satFat: Value(n.satFat),
            sodiumMg: Value(n.sodiumMg),
          ),
          where: (t) => t.id.equals(e.id),
        );
      }
      b.update(
        _db.meals,
        MealsCompanion(summary: const Value(null), updatedAt: Value(now)),
        where: (t) => t.id.isIn(ids),
      );
    });
    return (entries: entries, meals: meals);
  });

  /// Undoes [updateMeals]. A meal deleted since then stays deleted.
  Future<void> putMealsBack(OldMeals old) => _db.batch((b) {
    for (final e in old.entries) {
      b.update(
        _db.mealEntries,
        e.toCompanion(false),
        where: (t) => t.id.equals(e.id),
      );
    }
    for (final m in old.meals) {
      b.update(
        _db.meals,
        MealsCompanion(
          summary: Value(m.summary),
          updatedAt: Value(DateTime.now()),
        ),
        where: (t) => t.id.equals(m.id),
      );
    }
  });

  /// The pictures people chose, without the photos themselves.
  Stream<Map<String, ChosenPicture>> watchPictures() {
    final t = _db.foodPictures, own = _db.foodPictures.photo.isNotNull();
    return (_db.selectOnly(
      t,
    )..addColumns([t.foodId, t.picture, t.updatedAt, own])).watch().map(
      (rows) => {
        for (final r in rows)
          r.read(t.foodId)!: ChosenPicture(
            foodId: r.read(t.foodId)!,
            own: r.read(own)!,
            picture: r.read(t.picture),
            changed: r.read(t.updatedAt)!,
          ),
      },
    );
  }

  /// The kinds people chose, by food.
  Stream<Map<String, FoodKind>> watchKinds() {
    final t = _db.customFoods;
    return (_db.selectOnly(t)
          ..addColumns([t.id, t.kind])
          ..where(t.kind.isNotNull()))
        .watch()
        .map(
          (rows) => {
            for (final r in rows) r.read(t.id)!: ?_kinds[r.read(t.kind)],
          },
        );
  }

  Future<Uint8List?> ownPhoto(String foodId) async =>
      (await _pictureRow(foodId))?.photo;

  Future<FoodPictureRow?> _pictureRow(String foodId) => (_db.select(
    _db.foodPictures,
  )..where((t) => t.foodId.equals(foodId))).getSingleOrNull();

  /// Gives a food a [photo], or a [picture] of the app, or with neither only
  /// its sign.
  Future<void> setPicture(String foodId, {Uint8List? photo, String? picture}) =>
      _db
          .into(_db.foodPictures)
          .insertOnConflictUpdate(
            FoodPictureRow(
              foodId: foodId,
              photo: photo,
              picture: picture,
              updatedAt: DateTime.now(),
            ).toCompanion(false),
          );

  /// Back to the picture that the food has by itself.
  Future<void> clearPicture(String foodId) => (_db.delete(
    _db.foodPictures,
  )..where((t) => t.foodId.equals(foodId))).go();

  Future<void> saveProduct(OffProductRow row) =>
      _db.into(_db.offProducts).insertOnConflictUpdate(row.toCompanion(false));

  Future<OffProductRow?> product(String barcode) => (_db.select(
    _db.offProducts,
  )..where((t) => t.barcode.equals(barcode))).getSingleOrNull();

  Stream<Set<String>> watchFavourites() => _db
      .select(_db.favourites)
      .watch()
      .map((rows) => {for (final r in rows) r.foodId});

  Future<void> setFavourite(String id, {required bool on}) => on
      ? _db
            .into(_db.favourites)
            .insertOnConflictUpdate(
              FavouriteRow(foodId: id, updatedAt: DateTime.now()),
            )
      : (_db.delete(_db.favourites)..where((t) => t.foodId.equals(id))).go();

  /// Foods from recent meals with the amount used last, latest first.
  Future<List<RecentFood>> recent({int limit = 12}) =>
      _eaten(orderBy: 't DESC', limit: limit);

  /// The foods that are eaten most in [slot], with the amount used last. Those
  /// that [day] already has in that meal are left out.
  Future<List<RecentFood>> usual(
    MealSlot slot,
    DateTime day, {
    int limit = 2,
  }) => _eaten(
    where:
        'AND m.slot = ? AND m.day >= ? AND e.food_id NOT IN '
        '(SELECT x.food_id FROM meal_entries x JOIN meals y '
        'ON y.id = x.meal_id WHERE y.day = ? AND y.slot = ?)',
    values: [
      slot.name,
      dayKey(DateTime(day.year, day.month, day.day - 60)),
      dayKey(day),
      slot.name,
    ],
    orderBy: 'n DESC, t DESC',
    limit: limit,
  );

  Future<List<RecentFood>> _eaten({
    required String orderBy,
    required int limit,
    String where = '',
    List<String> values = const [],
  }) async {
    // With max(), SQLite takes the other columns from the same row.
    final rows = await _db
        .customSelect(
          'SELECT e.food_id AS id, e.quantity AS q, e.unit AS u, '
          'e.grams AS g, e.fat_level AS f, max(m.logged_at) AS t, '
          'count(*) AS n '
          'FROM meal_entries e JOIN meals m ON m.id = e.meal_id '
          'WHERE e.food_id NOT IN '
          '(SELECT id FROM custom_foods WHERE archived = 1) $where '
          'GROUP BY e.food_id ORDER BY $orderBy LIMIT ?',
          variables: [for (final v in values) Variable(v), Variable(limit)],
        )
        .get();
    return [
      for (final r in rows)
        if (await byId(r.read<String>('id')) case final food?)
          (
            food: food,
            portion: Portion(
              quantity: r.read<double>('q'),
              unit: PortionUnit.parse(r.read<String>('u')) ?? PortionUnit.gram,
              grams: r.read<double>('g'),
            ),
            fat: FatLevel.values
                .where((f) => f.name == r.readNullable<String>('f'))
                .firstOrNull,
          ),
    ];
  }

  Future<RankContext> _rankContext(Set<String> cuisines) async {
    final since = DateTime.now().subtract(const Duration(days: 90));
    final uses = await _db
        .customSelect(
          'SELECT e.food_id AS id, count(*) AS n FROM meal_entries e '
          'JOIN meals m ON m.id = e.meal_id WHERE m.logged_at >= ? '
          'GROUP BY e.food_id',
          variables: [Variable(since)],
        )
        .get();
    final favourites = await _db.select(_db.favourites).get();
    return RankContext(
      useCounts: {for (final r in uses) r.read<String>('id'): r.read<int>('n')},
      favourites: {for (final f in favourites) f.foodId},
      cuisines: cuisines,
    );
  }

  Future<List<Food>> _packCandidates(String query) async {
    String quote(String t) => '"${t.replaceAll('"', '')}"';
    final words = {
      ...normalise(query).split(' '),
      ...foldSpelling(query).split(' '),
      // "Eggs" also finds what is called "egg".
      ...normalise(query).split(' ').map(singular),
    }..remove('');
    final folded = foldSpelling(query);
    final grams = {
      for (var i = 0; i + 3 <= folded.length; i++) folded.substring(i, i + 3),
    }.where((g) => !g.contains(' '));

    // Recipes sit in the lowest row IDs, so they survive the limit.
    final rows = await _pack
        .customSelect(
          'SELECT rowid AS rid, * FROM foods WHERE rowid IN ('
          'SELECT rowid FROM (SELECT rowid FROM words WHERE words MATCH ?1 '
          'ORDER BY rank LIMIT 250) '
          "${grams.isEmpty ? '' : 'UNION SELECT rowid FROM (SELECT rowid FROM grams '
                    'WHERE grams MATCH ?2 AND rowid <= 400 LIMIT 400) '}"
          'UNION SELECT rowid FROM (SELECT rowid FROM words WHERE words MATCH ?1 '
          'AND rowid <= 400))',
          variables: [
            Variable(words.map((w) => '${quote(w)}*').join(' OR ')),
            if (grams.isNotEmpty) Variable(grams.map(quote).join(' OR ')),
          ],
        )
        .get();
    return [
      for (final f in await _toFoods(rows))
        if (sources.has(f.source)) f,
    ];
  }

  Future<List<Food>> _packFoods(
    String where, [
    List<Variable> variables = const [],
  ]) async => _toFoods(
    await _pack
        .customSelect(
          'SELECT rowid AS rid, * FROM foods WHERE $where',
          variables: variables,
        )
        .get(),
  );

  Future<List<Food>> _toFoods(List<QueryRow> rows) async {
    if (rows.isEmpty) return const [];
    final aliases = <int, List<String>>{};
    final ids = rows.map((r) => r.read<int>('rid')).join(',');
    for (final a
        in await _pack
            .customSelect(
              'SELECT food, alias FROM aliases WHERE food IN ($ids)',
            )
            .get()) {
      (aliases[a.read<int>('food')] ??= []).add(a.read<String>('alias'));
    }
    return [
      for (final r in rows)
        _toFood(
          r,
          FoodSource.parse(r.read<String>('source')),
          aliases: aliases[r.read<int>('rid')] ?? const [],
          servings: _servings(r.read<String>('servings')),
        ),
    ];
  }

  static Food _toFood(
    QueryRow r,
    FoodSource source, {
    List<String> aliases = const [],
    List<Serving> servings = const [],
  }) => Food(
    id: r.read<String>('id'),
    source: source,
    name: r.read<String>('name'),
    cuisine: r.readNullable<String>('cuisine'),
    aliases: aliases,
    servings: servings,
    addedFat100g: r.readNullable<double>('added_fat'),
    ownKind: _kinds[r.read<String>('kind')],
    same: r.readNullable<String>('same'),
    picture: r.readNullable<String>('picture'),
    similar: r.read<int>('near') == 1,
    per100g: Nutrients(
      kcal: r.read<double>('kcal'),
      protein: r.read<double>('protein'),
      carbs: r.read<double>('carbs'),
      fat: r.read<double>('fat'),
      fiber: r.readNullable<double>('fiber'),
      sugar: r.readNullable<double>('sugar'),
      satFat: r.readNullable<double>('sat_fat'),
      sodiumMg: r.readNullable<double>('sodium_mg'),
    ),
  );

  static final _kinds = {for (final k in FoodKind.values) k.name: k};

  static List<Serving> _servings(String json) => [
    for (final s in jsonDecode(json) as List<Object?>)
      ?Serving.fromJson(s! as Map<String, Object?>),
  ];
}
