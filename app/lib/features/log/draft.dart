import 'dart:typed_data';

import 'package:food_core/food_core.dart';
import 'package:meta/meta.dart';
import 'package:uuid/uuid.dart';

import '../../core/db/database.dart';
import '../../core/diary.dart';

/// How an item got into the diary. Names are stored.
enum Origin { search, barcode, text, voice, photo, quickMatch, copy }

/// What the app is unsure about and wants the user to check.
enum Doubt { food, amount, fat, hidden }

/// One food on the review screen, before it is saved.
@immutable
class DraftItem {
  const DraftItem({
    required this.key,
    required this.heard,
    required this.portion,
    required this.origin,
    required this.basis,
    this.food,
    this.options = const [],
    this.fat,
    this.doubts = const {},
    this.confidence,
    this.original,
    this.aiFoodId,
    this.aiGrams,
  });

  factory DraftItem.pick(
    Food food,
    Portion portion,
    Origin origin, {
    FatLevel? fat,
  }) => DraftItem(
    key: const Uuid().v4(),
    heard: food.name,
    food: food,
    portion: portion,
    fat: fat ?? (food.cookedInFat ? FatLevel.normal : null),
    origin: origin,
    basis: portion.unit.isWeight
        ? PortionBasis.weighed
        : PortionBasis.householdMeasure,
  );

  /// Rebuilds an editable item from a saved entry. When the food is gone, its
  /// saved nutrients stand in for it.
  factory DraftItem.saved(MealEntryRow e, Food? food) {
    final unit = PortionUnit.parse(e.unit) ?? PortionUnit.gram;
    return DraftItem(
      key: e.id,
      heard: e.foodName,
      food:
          food ??
          Food(
            id: e.foodId,
            source: FoodSource.parse(e.foodSource),
            name: e.foodName,
            per100g: e.nutrients.scale(100 / e.grams),
            servings: [
              if (!unit.isWeight && e.quantity > 0)
                Serving(unit, e.grams / e.quantity),
            ],
          ),
      portion: Portion(
        quantity: e.quantity,
        unit: unit,
        grams: e.grams,
        measured:
            food == null ||
            Portion.resolve(e.quantity, unit, food.servings).measured,
      ),
      fat: FatLevel.values.where((f) => f.name == e.fatLevel).firstOrNull,
      origin: Origin.values.firstWhere(
        (o) => o.name == e.origin,
        orElse: () => Origin.search,
      ),
      basis: PortionBasis.values.firstWhere(
        (b) => b.name == e.basis,
        orElse: () => PortionBasis.householdMeasure,
      ),
      confidence: e.confidence,
      original: e,
    );
  }

  final String key;

  /// The name the user or the AI gave.
  final String heard;

  /// Null until the item is matched to a food.
  final Food? food;
  final List<Food> options;
  final Portion portion;
  final FatLevel? fat;
  final Origin origin;
  final PortionBasis basis;
  final Set<Doubt> doubts;
  final double? confidence;

  /// The saved entry, while it is unchanged.
  final MealEntryRow? original;

  /// What the AI step chose, to record corrections on the phone.
  final String? aiFoodId;
  final double? aiGrams;

  bool get asksFat => food?.cookedInFat ?? false;

  Nutrients get nutrients {
    if (original != null) return original!.nutrients;
    final f = food;
    return f == null ? Nutrients.zero : calculate(f, portion.grams, fat: fat);
  }

  KcalRange get range => kcalRange(nutrients.kcal, basis);

  DraftItem withFood(Food f) => _copy(
    food: f,
    portion: Portion.resolve(
      portion.quantity,
      portion.unit,
      f.servings,
      guess: portion.measured || portion.quantity <= 0
          ? null
          : portion.grams / portion.quantity,
    ),
    fat: () => f.cookedInFat ? fat ?? FatLevel.normal : null,
    doubts: {...doubts}..remove(Doubt.food),
  );

  DraftItem withPortion(Portion p) => _copy(
    portion: p,
    basis: p.unit.isWeight
        ? PortionBasis.weighed
        : PortionBasis.householdMeasure,
    doubts: {...doubts}
      ..remove(Doubt.amount)
      ..remove(Doubt.hidden),
  );

  DraftItem withFat(FatLevel f) =>
      _copy(fat: () => f, doubts: {...doubts}..remove(Doubt.fat));

  DraftItem confirmed() => _copy(doubts: const {}, keepOriginal: true);

  DraftItem _copy({
    Food? food,
    Portion? portion,
    FatLevel? Function()? fat,
    PortionBasis? basis,
    Set<Doubt>? doubts,
    bool keepOriginal = false,
  }) => DraftItem(
    key: key,
    heard: heard,
    food: food ?? this.food,
    options: options,
    portion: portion ?? this.portion,
    fat: fat == null ? this.fat : fat(),
    origin: origin,
    basis: basis ?? this.basis,
    doubts: doubts ?? this.doubts,
    confidence: confidence,
    original: keepOriginal ? original : null,
    aiFoodId: aiFoodId,
    aiGrams: aiGrams,
  );

  MealEntryRow toEntry(String mealId, int position) {
    final f = food!, n = nutrients;
    return MealEntryRow(
      id: key,
      mealId: mealId,
      position: position,
      foodId: f.id,
      foodSource: f.source.name,
      foodName: f.title,
      grams: portion.grams,
      quantity: portion.quantity,
      unit: portion.unit.id,
      fatLevel: fat?.name,
      origin: origin.name,
      basis: basis.name,
      confidence: confidence,
      kcal: n.kcal,
      protein: n.protein,
      carbs: n.carbs,
      fat: n.fat,
      fiber: n.fiber,
      sugar: n.sugar,
      satFat: n.satFat,
      sodiumMg: n.sodiumMg,
    );
  }
}

/// A meal being reviewed or edited.
@immutable
class MealDraft {
  const MealDraft({
    required this.id,
    required this.loggedAt,
    required this.slot,
    this.day,
    this.items = const [],
    this.order = const [],
    this.heardText,
    this.note,
    this.photo,
    this.photoPath,
    this.aiRunId,
    this.sentTo = const {},
    this.summary,
    this.decisionsFailed = false,
    this.isNew = true,
  });

  factory MealDraft.empty(DateTime day, MealSlot slot) {
    final now = DateTime.now();
    return MealDraft(
      id: const Uuid().v4(),
      loggedAt: DateTime(day.year, day.month, day.day, now.hour, now.minute),
      slot: slot,
    );
  }

  final String id;
  final DateTime loggedAt;

  /// The day of a saved meal, as in [dayKey]. It stays the same in another time
  /// zone, where [loggedAt] can be on the day before.
  final String? day;
  final MealSlot slot;
  final List<DraftItem> items;

  /// Item keys in the order they were said. The review shows doubtful foods
  /// first, but the diary keeps the user's order.
  final List<String> order;

  /// The typed or spoken text behind this meal.
  final String? heardText;
  final String? note;
  final Uint8List? photo;
  final String? photoPath;
  final String? aiRunId;

  /// Everyone who got something of this meal. Empty when it stayed here.
  final Set<String> sentTo;
  final String? summary;

  /// The decision step failed, so fixed rules picked the answers.
  final bool decisionsFailed;
  final bool isNew;

  /// The day in the Diary that this meal belongs to.
  DateTime get date => day == null ? loggedAt : DateTime.parse(day!);

  Nutrients get total => sumNutrients(items.map((i) => i.nutrients));
  KcalRange get range =>
      items.map((i) => i.range).fold(const KcalRange(0, 0), (a, b) => a + b);

  MealDraft copyWith({
    MealSlot? slot,
    List<DraftItem>? items,
    DateTime? loggedAt,
    Set<String>? sentTo,
  }) => MealDraft(
    id: id,
    loggedAt: loggedAt ?? this.loggedAt,
    day: loggedAt == null ? day : null,
    slot: slot ?? this.slot,
    items: items ?? this.items,
    order: order,
    heardText: heardText,
    note: note,
    photo: photo,
    photoPath: photoPath,
    aiRunId: aiRunId,
    sentTo: sentTo ?? this.sentTo,
    // It tells the old foods and the old meal of the day.
    summary: items == null && slot == null ? summary : null,
    decisionsFailed: decisionsFailed,
    isNew: isNew,
  );

  Meal toMeal({String? photoPath}) => Meal(
    MealRow(
      id: id,
      loggedAt: loggedAt,
      day: day ?? dayKey(loggedAt),
      slot: slot.name,
      note: note,
      photoPath: photoPath ?? this.photoPath,
      aiRunId: aiRunId,
      summary: summary,
      updatedAt: DateTime.now(),
    ),
    [for (final (i, item) in _saidOrder.indexed) item.toEntry(id, i)],
  );

  /// Foods added later come last.
  List<DraftItem> get _saidOrder => [
    for (final k in order) ...items.where((i) => i.key == k),
    ...items.where((i) => !order.contains(i.key)),
  ];
}
