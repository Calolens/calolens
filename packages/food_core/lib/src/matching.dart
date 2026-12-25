import 'dart:math' as math;

import 'package:meta/meta.dart';

import 'food.dart';

/// Lowercases, strips punctuation and collapses spaces, keeping letters and
/// combining marks of every script. Dart's `\w` is ASCII only, so Unicode
/// classes are used instead.
String normalise(String s) => s
    .toLowerCase()
    .replaceAll(RegExp(r'[\u200b-\u200d\ufeff]'), '')
    .replaceAll(RegExp(r'[^\p{L}\p{M}\p{N}]+', unicode: true), ' ')
    .trim();

/// Common romanisation differences in Indian dish names, folded so that
/// "sambhar" meets "sambar" and "daal" meets "dal".
String foldSpelling(String s) =>
    normalise(s)
        .replaceAll(RegExp('aa+'), 'a')
        .replaceAll(RegExp('ee+'), 'i')
        .replaceAll(RegExp('oo+'), 'u')
        .replaceAllMapped(RegExp('([bdgjkt])h'), (m) => m[1]!)
        .replaceAll('zh', 'l')
        .replaceAll('w', 'v')
        .replaceAllMapped(RegExp(r'([a-z])\1'), (m) => m[1]!);

/// Trigram similarity from 0 to 1 (Dice coefficient).
double similarity(String a, String b) {
  if (a == b) return 1;
  final x = _trigrams(a), y = _trigrams(b);
  if (x.isEmpty || y.isEmpty) return 0;
  return 2 * x.intersection(y).length / (x.length + y.length);
}

Set<String> _trigrams(String s) {
  final p = '  $s ';
  return {for (var i = 0; i + 3 <= p.length; i++) p.substring(i, i + 3)};
}

/// What the ranker knows about the user.
@immutable
class RankContext {
  const RankContext({
    this.useCounts = const {},
    this.favourites = const {},
    this.cuisines = const {},
  });

  /// How often each food ID was logged.
  final Map<String, int> useCounts;
  final Set<String> favourites;
  final Set<String> cuisines;
}

@immutable
class FoodMatch {
  const FoodMatch(this.food, this.score, {required this.exact});

  final Food food;

  /// 0 to 1 for how well the text matches, before history boosts.
  final double score;

  /// The name or an alias equals the query, ignoring case and spelling
  /// variants.
  final bool exact;
}

/// Text similarity between [query] and the best of the food's names.
double textScore(String query, Food food) {
  final q = normalise(query), qf = foldSpelling(query);
  if (q.isEmpty) return 0;
  var best = 0.0;
  for (final name in [food.name, ...food.aliases]) {
    final n = normalise(name);
    if (n.isEmpty) continue;
    final nf = foldSpelling(name);
    if (n == q) return 1;
    if (nf == qf) {
      best = math.max(best, 0.97);
      continue;
    }
    final qTokens = qf.split(' '), nTokens = nf.split(' ');
    final hits = qTokens
        .where((t) => nTokens.any((u) => u.startsWith(t)))
        .length;
    // Coverage both ways, so "dal" prefers "dal" over "dal makhani with rice".
    final cover = hits / qTokens.length;
    final spec = math.min(1, qTokens.length / nTokens.length);
    // The first word of a food name is usually the food itself.
    final head = nTokens.first.startsWith(qTokens.first) ? 0.06 : 0.0;
    final token = cover == 0 ? 0.0 : cover * (0.62 + 0.24 * spec) + head;
    best = math.max(best, math.max(token, 0.85 * similarity(qf, nf)));
  }
  return math.min(best, 0.96 + (best >= 0.97 ? 0.01 : 0));
}

/// Orders [candidates]: exact names first, then text match with boosts for
/// history, favourites and cuisine.
List<FoodMatch> rank(
  String query,
  Iterable<Food> candidates, {
  RankContext context = const RankContext(),
  int limit = 10,
  double minScore = 0.3,
}) {
  final scored = <(double, FoodMatch)>[];
  for (final f in candidates) {
    final s = textScore(query, f);
    if (s < minScore) continue;
    final uses = context.useCounts[f.id] ?? 0;
    var total = s;
    if (s >= 0.97) total += 1;
    total += math.min(0.18, 0.05 * math.log(1 + uses));
    if (context.favourites.contains(f.id)) total += 0.08;
    if (f.cuisine != null && context.cuisines.contains(f.cuisine)) {
      total += 0.04;
    }
    // Prepared dishes and the user's own foods suit meal logging better than
    // raw ingredients with a similar name.
    if (f.source == FoodSource.recipe || f.source == FoodSource.user) {
      total += 0.05;
    }
    scored.add((total, FoodMatch(f, s, exact: s >= 0.97)));
  }
  scored.sort((a, b) {
    final c = b.$1.compareTo(a.$1);
    if (c != 0) return c;
    final l = a.$2.food.name.length.compareTo(b.$2.food.name.length);
    return l != 0 ? l : a.$2.food.id.compareTo(b.$2.food.id);
  });
  return [for (final e in scored.take(limit)) e.$2];
}
