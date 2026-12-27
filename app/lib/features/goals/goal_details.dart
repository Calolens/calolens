import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';

import '../../core/state.dart';

/// Where the answers of the goal page are stored.
const goalDetailsKey = 'goal_details';

/// The answers of the goal page that other pages need.
class GoalDetails {
  const GoalDetails({this.sex, this.aim, this.trainingAge, this.trainingDays});

  /// Leaves out what cannot be read, because a restored backup can hold
  /// anything.
  factory GoalDetails.parse(String? json) {
    try {
      final d = jsonDecode(json ?? '{}') as Map<String, Object?>;
      return GoalDetails(
        sex: BodySex.values.asNameMap()[d['sex']],
        aim: Aim.values.asNameMap()[d['aim']],
        trainingAge: TrainingAge.values.asNameMap()[d['trainingAge']],
        trainingDays: switch (d['trainingDays']) {
          final num n => n.toInt(),
          _ => null,
        },
      );
    } on Object {
      return const GoalDetails();
    }
  }

  final BodySex? sex;
  final Aim? aim;
  final TrainingAge? trainingAge;
  final int? trainingDays;
}

final goalDetailsProvider = StreamProvider.autoDispose<GoalDetails>((ref) {
  final db = ref.watch(databaseProvider);
  final row = db.select(db.settings)
    ..where((t) => t.key.equals(goalDetailsKey));
  return row.watchSingleOrNull().map((r) => GoalDetails.parse(r?.value));
});
