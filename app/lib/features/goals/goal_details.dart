import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';

import '../../core/state.dart';

/// Where the answers of the goal page are stored.
const goalDetailsKey = 'goal_details';

/// Where the day of the last answered check-in is stored.
const checkInKey = 'check_in';

/// The answers of the goal page that other pages need.
class GoalDetails {
  const GoalDetails({
    this.raw = const {},
    this.sex,
    this.aim,
    this.trainingAge,
    this.change = 0,
    this.height,
  });

  /// Leaves out what cannot be read, because a restored backup can hold
  /// anything.
  factory GoalDetails.parse(String? json) {
    try {
      final d = jsonDecode(json ?? '{}') as Map<String, Object?>;
      double? number(Object? v) => v is num && v.isFinite ? v.toDouble() : null;
      return GoalDetails(
        raw: d,
        sex: BodySex.values.asNameMap()[d['sex']],
        aim: Aim.values.asNameMap()[d['aim']],
        trainingAge: TrainingAge.values.asNameMap()[d['trainingAge']],
        change: number(d['change']) ?? 0,
        height: number(d['height']),
      );
    } on Object {
      return const GoalDetails();
    }
  }

  final BodySex? sex;
  final Aim? aim;
  final TrainingAge? trainingAge;

  /// How far from maintenance the goal is, such as -0.2.
  final double change;

  /// In cm.
  final double? height;

  /// Everything, as it is stored.
  final Map<String, Object?> raw;

  /// What the check-ins found counts for one way of living. With another
  /// activity it no longer fits.
  static String livingOf(Map<String, Object?> d) =>
      '${d['activity']} ${d['trainingDays']}';

  /// How far the check-ins found the body from the formula, in kcal a day.
  static double learnedIn(Map<String, Object?> d) => switch (d['learned']) {
    final num v
        when v.isFinite && v.abs() <= 1500 && d['learnedFor'] == livingOf(d) =>
      v.toDouble(),
    _ => 0,
  };

  /// The answers after a check-in moved the goal by [kcal] to [goal].
  String moved(double kcal, Goal goal) => jsonEncode({
    ...raw,
    'learned': learnedIn(raw) + kcal / (1 + change),
    'learnedFor': livingOf(raw),
    if (raw['protein'] != null) 'protein': goal.protein,
    if (raw['protein'] != null) 'fat': goal.fat,
  });
}

final goalDetailsProvider = StreamProvider.autoDispose<GoalDetails>((ref) {
  final db = ref.watch(databaseProvider);
  final row = db.select(db.settings)
    ..where((t) => t.key.equals(goalDetailsKey));
  return row.watchSingleOrNull().map((r) => GoalDetails.parse(r?.value));
});
