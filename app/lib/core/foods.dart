import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:food_core/food_core.dart';
import 'package:uuid/uuid.dart';

import 'db/database.dart';

/// A food and how it was logged last time.
typedef RecentFood = ({Food food, Portion portion, FatLevel? fat});

/// Finds foods in the bundled database, the user's own foods and scanned
/// products. Everything here works offline.
class FoodRepository {
  FoodRepository(this._db, this._pack);

  final AppDatabase _db;
  final PackDatabase _pack;

  Future<Map<String, String>> packInfo() async => {
    for (final r in await _pack.customSelect('SELECT * FROM meta').get())
      r.read<String>('key'): r.read<String>('value'),
  };

  Future<List<FoodMatch>> search(
    String query, {
    Set<String> cuisines = const {},
    int limit = 30,
  }) async {
    if (normalise(query).isEmpty) return const [];
    final (pack, own, context) = await (
      _packCandidates(query),
      ownFoods(),
      _rankContext(cuisines),
    ).wait;
    return rank(query, [...own, ...pack], context: context, limit: limit);
  }

  Future<Food?> byId(String id) async {
    if (id.startsWith('off:')) {
      final row = await (_db.select(
        _db.offProducts,
      )..where((t) => t.barcode.equals(id.substring(4)))).getSingleOrNull();
      return row?.toFood();
    }
    final own = await (_db.select(
      _db.customFoods,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (own != null) return own.toFood(_servings(own.servingsJson));
    final rows = await _pack
        .customSelect(
          'SELECT rowid AS rid, * FROM foods WHERE id = ?',
          variables: [Variable(id)],
        )
        .get();
    return (await _toFoods(rows)).firstOrNull;
  }

  Future<List<Food>> byIds(Iterable<String> ids) async => [
    for (final f in await Future.wait(ids.map(byId))) ?f,
  ];

  /// The user's own foods and scanned products.
  Future<List<Food>> ownFoods() async {
    final custom = await (_db.select(
      _db.customFoods,
    )..where((t) => t.archived.not())).get();
    final off = await _db.select(_db.offProducts).get();
    return [
      for (final r in custom) r.toFood(_servings(r.servingsJson)),
      for (final r in off) r.toFood(),
    ];
  }

  /// All dishes with a recipe, for Quick match and speech hints.
  Future<List<Food>> dishes() async => _toFoods(
    await _pack
        .customSelect(
          "SELECT rowid AS rid, * FROM foods WHERE source = 'recipe'",
        )
        .get(),
  );

  Future<Food> saveCustom({
    required String name,
    required Nutrients per100g,
    required List<Serving> servings,
    String? id,
    String? brand,
    FoodSource source = FoodSource.user,
  }) async {
    final row = CustomFoodRow(
      id: id ?? 'user:${const Uuid().v4()}',
      source: source.name,
      name: name.trim(),
      brand: brand == null || brand.trim().isEmpty ? null : brand.trim(),
      servingsJson: jsonEncode([for (final s in servings) s.toJson()]),
      archived: false,
      updatedAt: DateTime.now(),
      kcal: per100g.kcal,
      protein: per100g.protein,
      carbs: per100g.carbs,
      fat: per100g.fat,
      fiber: per100g.fiber,
      sugar: per100g.sugar,
      satFat: per100g.satFat,
      sodiumMg: per100g.sodiumMg,
    );
    // With false, an emptied value replaces the old one.
    await _db
        .into(_db.customFoods)
        .insertOnConflictUpdate(row.toCompanion(false));
    return row.toFood(servings);
  }

  /// Hides a food from search. Logged meals keep their own copy.
  Future<void> archive(String id) =>
      (_db.update(_db.customFoods)..where((t) => t.id.equals(id))).write(
        CustomFoodsCompanion(
          archived: const Value(true),
          updatedAt: Value(DateTime.now()),
        ),
      );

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
  Future<List<RecentFood>> recent({int limit = 12}) async {
    // With max(), SQLite takes the other columns from the same row.
    final rows = await _db
        .customSelect(
          'SELECT e.food_id AS id, e.quantity AS q, e.unit AS u, '
          'e.grams AS g, e.fat_level AS f, max(m.logged_at) AS t '
          'FROM meal_entries e JOIN meals m ON m.id = e.meal_id '
          'WHERE e.food_id NOT IN '
          '(SELECT id FROM custom_foods WHERE archived = 1) '
          'GROUP BY e.food_id ORDER BY t DESC LIMIT ?',
          variables: [Variable(limit)],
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
    return _toFoods(rows);
  }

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
        Food(
          id: r.read<String>('id'),
          source: FoodSource.parse(r.read<String>('source')),
          name: r.read<String>('name'),
          cuisine: r.readNullable<String>('cuisine'),
          aliases: aliases[r.read<int>('rid')] ?? const [],
          servings: _servings(r.read<String>('servings')),
          addedFat100g: r.readNullable<double>('added_fat'),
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
        ),
    ];
  }

  static List<Serving> _servings(String json) => [
    for (final s in jsonDecode(json) as List<Object?>)
      ?Serving.fromJson(s! as Map<String, Object?>),
  ];
}
