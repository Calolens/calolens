import 'dart:math' as math;

import 'package:meta/meta.dart';

import 'printed_text.dart';

/// What a nutrition table can say about a food.
enum LabelField { kcal, protein, carbs, sugar, fat, satFat, fiber, sodium }

/// One number from a nutrition table, for 100 g or 100 ml.
@immutable
class LabelValue {
  const LabelValue(this.value, {this.doubtful = false});

  final double value;

  /// Whether a person should compare this with the packet.
  final bool doubtful;

  LabelValue get doubted => LabelValue(value, doubtful: true);

  @override
  String toString() => '$value${doubtful ? '?' : ''}';
}

/// A nutrition table as it was read from a photo.
@immutable
class LabelReading {
  const LabelReading(
    this.values, {
    this.servingGrams,
    this.liquid = false,
    this.perServing = false,
  });

  /// Reads the table. The result is empty when there is none.
  factory LabelReading.of(List<PrintedText> text) => _Table(text).read();

  /// Several looks at the same packet. A number that most of them agree on
  /// wins, and any other is doubtful.
  factory LabelReading.together(List<LabelReading> looks) {
    if (looks.length == 1) return looks.single;
    final out = <LabelField, LabelValue>{};
    for (final f in LabelField.values) {
      final all = [for (final l in looks) ?l.values[f]];
      if (all.isEmpty) continue;
      var best = all.first;
      var votes = 0;
      for (final v in all) {
        final same = all.where((o) => _near(o.value, v.value, 0.005)).toList();
        final clean = same.where((o) => !o.doubtful).length;
        if (same.length * 10 + clean <= votes) continue;
        votes = same.length * 10 + clean;
        best = LabelValue(
          v.value,
          doubtful:
              clean < 2 && clean * 2 <= all.length ||
              same.length * 2 <= all.length,
        );
      }
      out[f] = best;
    }
    double? serving;
    for (final l in looks) {
      serving ??= l.servingGrams;
    }
    return LabelReading(
      _judged(out),
      servingGrams: serving,
      liquid: looks.where((l) => l.liquid).length * 2 > looks.length,
      perServing: looks.where((l) => l.perServing).length * 2 > looks.length,
    );
  }

  /// Numbers that were copied from a packet in another way, with the same
  /// checks. [grams] is the amount they are for.
  factory LabelReading.copied(
    Map<LabelField, double?> numbers, {
    double grams = 100,
    double? servingGrams,
    bool perServing = false,
    bool liquid = false,
    bool unsure = false,
  }) => LabelReading(
    _judged({
      for (final MapEntry(:key, :value) in numbers.entries)
        if (value != null)
          key: LabelValue(value * 100 / grams, doubtful: unsure),
    }),
    servingGrams: servingGrams,
    liquid: liquid,
    perServing: perServing,
  );

  final Map<LabelField, LabelValue> values;

  /// The weight of one serving, when the packet says it.
  final double? servingGrams;

  /// Whether the table is for 100 ml.
  final bool liquid;

  /// Whether the numbers are for one serving whose weight could not be read,
  /// and so not for 100 g.
  final bool perServing;

  /// This reading, with a doubt at every number that [other] read differently.
  LabelReading against(LabelReading other) => LabelReading(
    {
      for (final MapEntry(:key, :value) in values.entries)
        key: switch (other[key]) {
          final o? when !_near(o, value.value, 0.012) => value.doubted,
          _ => value,
        },
    },
    servingGrams: servingGrams,
    liquid: liquid,
    perServing: perServing,
  );

  static const main = [
    LabelField.kcal,
    LabelField.protein,
    LabelField.carbs,
    LabelField.fat,
  ];

  /// The main numbers that were not found.
  List<LabelField> get missing => [
    for (final f in main)
      if (!values.containsKey(f)) f,
  ];

  bool get isEmpty => values.isEmpty;

  /// How much this reading is worth beside another one of the same packet.
  double get worth =>
      main.where(values.containsKey).length * 3 +
      values.length +
      main.where((f) => !(values[f]?.doubtful ?? true)).length * 2.0;

  /// Enough to be worth showing.
  bool get isTable => missing.length <= 1;

  /// Complete, and nothing to check.
  bool get isClear =>
      missing.isEmpty && main.every((f) => !values[f]!.doubtful);

  double? operator [](LabelField f) => values[f]?.value;

  Set<LabelField> get doubts => {
    for (final e in values.entries)
      if (e.value.doubtful) e.key,
  };

  @override
  String toString() =>
      '${values.map((k, v) => MapEntry(k.name, v))} '
      'serving $servingGrams${liquid ? ' ml' : ''}';
}

/// Where on the photo the nutrition table probably is, or null when no word
/// of one was read.
({double left, double top, double right, double bottom})? labelArea(
  List<PrintedText> text,
) {
  var left = double.infinity;
  var top = double.infinity;
  var right = double.negativeInfinity;
  var bottom = double.negativeInfinity;
  var line = 0.0;
  var found = 0;
  void add(PrintedText t) {
    final w = (t.width * math.cos(t.angle)).abs() / 2;
    final h = (t.width * math.sin(t.angle)).abs() / 2 + t.height / 2;
    left = math.min(left, t.x - w);
    right = math.max(right, t.x + w);
    top = math.min(top, t.y - h);
    bottom = math.max(bottom, t.y + h);
  }

  for (final t in text) {
    final words = t.text.toLowerCase();
    if (_nameOf(words) == null && !words.contains('nutri')) continue;
    add(t);
    line = math.max(line, t.height);
    found++;
  }
  if (found == 0) return null;
  // The numbers stand to the right, and there may be more rows below.
  final wide = right - left;
  final tall = bottom - top;
  final few = found < 4;
  return (
    left: left - line * 2 - (few ? wide : wide * 0.15),
    top: top - line * 4 - (few ? wide * 0.5 : 0),
    right: right + wide * (few ? 1.2 : 0.8) + line * 4,
    bottom: bottom + line * 4 + (few ? wide : tall * 0.15),
  );
}

/// One number with its unit, and not a telephone number or an address.
final _amount = RegExp(
  r'^[^0-9A-Za-z]*[0-9]{1,4}([.,][0-9]*)?\s*[A-Za-z%()*]{0,6}\W*$',
);

/// How far the packet leans. Long lines tell it better than short ones.
double _leanOf(List<PrintedText> text) {
  final all = [...text]..sort((a, b) => a.angle.compareTo(b.angle));
  final half = all.fold(0.0, (s, t) => s + t.width) / 2;
  var sum = 0.0;
  for (final t in all) {
    sum += t.width;
    if (sum >= half) return t.angle;
  }
  return 0;
}

/// Whether a second look at this line could change the table. Not when it is a
/// name that is already understood, nor a long line such as the ingredients.
bool isWorthAnotherLook(String text) =>
    text.length <= 40 &&
    (text.contains(RegExp('[0-9]')) || _nameOf(text) == null);

/// A nutrition table in a photo that is still being read.
typedef SeenTable = ({
  /// The rows that were read so far: every name, and every number beside one.
  List<PrintedText> rows,

  /// All of the table, with the rows that are not read yet.
  ({double x, double y, double width, double height, double angle}) frame,
});

/// Finds the table among the [text] read so far. [waiting] are the lines that
/// were found but not read yet, so their text is empty. Null until two
/// names that stand together and a number beside one were read, because less
/// can be anything on a packet.
SeenTable? seenTable(
  List<PrintedText> text, [
  List<PrintedText> waiting = const [],
]) {
  final names = [
    for (final t in text)
      if (_nameOf(t.text) != null) t,
  ];
  if (names.length < 2) return null;
  double middle(Iterable<double> all) =>
      (all.toList()..sort())[all.length ~/ 2];
  // All of it as if the table stood straight.
  final lean = _leanOf(text);
  final tall = middle(names.map((t) => t.height));
  PrintedText straight(PrintedText t) => t.turned(lean);
  double left(PrintedText t) => t.x - t.width / 2;
  double right(PrintedText t) => t.x + t.width / 2;

  // Words such as "sugar" also stand in the ingredients. The table is where
  // most of them follow each other.
  final sorted = [for (final t in names) (t, straight(t))]
    ..sort((a, b) => a.$2.y.compareTo(b.$2.y));
  var best = <(PrintedText, PrintedText)>[];
  var group = <(PrintedText, PrintedText)>[];
  for (final n in sorted) {
    if (group.isNotEmpty && n.$2.y - group.last.$2.y > tall * 5) group = [];
    group.add(n);
    if (group.length > best.length) best = group;
  }
  if (best.length < 2) return null;

  bool sameRow(PrintedText a, PrintedText b) =>
      (a.y - b.y).abs() < math.max(a.height, b.height) * 0.6;
  final rows = [...best];
  for (final t in text) {
    if (!_amount.hasMatch(t.text) || names.contains(t)) continue;
    final s = straight(t);
    if (best.any((n) => sameRow(n.$2, s) && s.x > n.$2.x)) rows.add((t, s));
  }

  // Without a number it is praise: "energy and protein for your child".
  final counted = rows.length > best.length;
  if (!counted && !best.any((n) => n.$1.text.contains(RegExp('[0-9]')))) {
    return null;
  }

  final all = [for (final r in rows) r.$2];
  final start = middle(best.map((n) => left(n.$2)));
  var bottom = best.last.$2.y;
  final unread = [
    for (final t in waiting)
      if (t.height < tall * 1.8 && t.height > tall * 0.5) straight(t),
  ]..sort((a, b) => a.y.compareTo(b.y));
  // Rows go on below at the same edge, and no wider than those above.
  final wide = all.map(right).reduce(math.max) - start;
  for (final t in unread) {
    if (t.y < bottom - tall || t.y - bottom > tall * 3) continue;
    if ((left(t) - start).abs() > tall * 1.5 || t.width > wide * 1.2) continue;
    all.add(t);
    bottom = t.y;
  }
  // Its columns are known once a number was read.
  final room = wide * (counted ? 1.2 : 2.5);
  for (final t in unread) {
    if (left(t) > start && all.any((n) => sameRow(n, t) && t.x > n.x)) {
      if (right(t) - start < room) all.add(t);
    }
  }
  final x0 = all.map(left).reduce(math.min) - tall * 0.5;
  final x1 = all.map(right).reduce(math.max) + tall * 0.5;
  final y0 = all.map((t) => t.y - t.height / 2).reduce(math.min) - tall * 0.3;
  final y1 = all.map((t) => t.y + t.height / 2).reduce(math.max) + tall * 0.3;
  final c = math.cos(lean);
  final s = math.sin(lean);
  final x = (x0 + x1) / 2;
  final y = (y0 + y1) / 2;
  return (
    rows: [for (final r in rows) r.$1],
    frame: (
      x: x * c - y * s,
      y: x * s + y * c,
      width: x1 - x0,
      height: y1 - y0,
      angle: lean,
    ),
  );
}

bool _near(double a, double b, double part, [double least = 0.051]) =>
    (a - b).abs() <= math.max(least, math.max(a.abs(), b.abs()) * part);

/// The energy that protein, carbs and fat give.
double _energyOf(double p, double c, double f) => 4 * p + 4 * c + 9 * f;

/// Whether the energy fits the rest. Fibre can count half, or not at all.
bool _fits(double kcal, double p, double c, double f, double fiber) {
  final high = _energyOf(p, c, f) + fiber * 2;
  final low = _energyOf(p, math.max(0, c - fiber), f);
  // Whole grams and tens of calories can be off by about 8.
  final room = math.max(math.min(8, kcal * 0.2), kcal * 0.06);
  return kcal <= high + room && kcal >= low - room;
}

/// Marks what does not fit together.
Map<LabelField, LabelValue> _judged(Map<LabelField, LabelValue> v) {
  final out = {...v};
  void doubt(Iterable<LabelField> all) {
    for (final f in all) {
      final now = out[f];
      if (now != null) out[f] = now.doubted;
    }
  }

  double? at(LabelField f) => out[f]?.value;
  final kcal = at(LabelField.kcal);
  final p = at(LabelField.protein);
  final c = at(LabelField.carbs);
  final f = at(LabelField.fat);
  if (kcal == null || p == null || c == null || f == null) {
    // Nothing can check the others.
    doubt(LabelField.values);
  } else if (!_fits(kcal, p, c, f, at(LabelField.fiber) ?? 0) ||
      p + c + f > 105 ||
      kcal > 905) {
    doubt(LabelField.values);
  }
  bool above(double? part, double? whole) =>
      part != null && whole != null && part > whole + 0.051;
  if (above(at(LabelField.sugar), c)) {
    doubt([LabelField.sugar, LabelField.carbs]);
  }
  if (above(at(LabelField.satFat), f)) {
    doubt([LabelField.satFat, LabelField.fat]);
  }
  if ((at(LabelField.fiber) ?? 0) > 60) doubt([LabelField.fiber]);
  if ((at(LabelField.sodium) ?? 0) > 5000) doubt([LabelField.sodium]);
  return out;
}

// What a word on a label stands for. [_other] ends the row of the one before.
enum _Name {
  energy(LabelField.kcal),
  protein(LabelField.protein),
  carbs(LabelField.carbs),
  addedSugar(null),
  sugar(LabelField.sugar),
  fat(LabelField.fat),
  satFat(LabelField.satFat),
  fiber(LabelField.fiber),
  sodium(LabelField.sodium),
  salt(null),
  other(null);

  const _Name(this.field);

  final LabelField? field;
}

class _Row {
  _Row(this.name, this.at, this.words);

  final _Name name;
  final PrintedText at;
  final String words;
}

class _Number {
  _Number(
    this.value,
    this.unit,
    this.at, {
    required this.text,
    this.less = false,
  });

  final double value;

  /// kcal, kj, g, mg, mcg, ml, % or nothing.
  final String unit;
  final PrintedText at;
  final String text;
  final bool less;

  int get decimals {
    final dot = text.indexOf('.');
    return dot < 0 ? 0 : text.length - dot - 1;
  }
}

enum _Kind { per100, serving, percent, unknown }

class _Column {
  _Column(this.numbers);

  final List<_Number> numbers;
  _Kind kind = _Kind.unknown;
  double? grams;
  bool liquid = false;

  double get left =>
      numbers.map((n) => n.at.x - n.at.width / 2).reduce(math.min);
  double get right =>
      numbers.map((n) => n.at.x + n.at.width / 2).reduce(math.max);
  double get x => numbers.fold(0.0, (s, n) => s + n.at.x) / numbers.length;
}

final _wordEnd = RegExp('[^a-z]+');

/// How many letters differ, up to [most].
int _difference(String a, String b, int most) {
  if ((a.length - b.length).abs() > most) return most + 1;
  var row = [for (var i = 0; i <= b.length; i++) i];
  for (var i = 0; i < a.length; i++) {
    final next = [i + 1];
    for (var j = 0; j < b.length; j++) {
      next.add(
        math.min(
          math.min(next[j], row[j + 1]) + 1,
          row[j] + (a[i] == b[j] ? 0 : 1),
        ),
      );
    }
    row = next;
  }
  return row.last;
}

bool _isWord(String word, String wanted) {
  if (word == wanted) return true;
  final most = wanted.length >= 9
      ? 3
      : (wanted.length >= 6 ? 2 : (wanted.length >= 5 ? 1 : 0));
  return most > 0 && _difference(word, wanted, most) <= most;
}

const _others = [
  'calcium',
  'iron',
  'vitamin',
  'potassium',
  'zinc',
  'magnesium',
  'iodine',
  'phosphorus',
  'cholesterol',
  'mufa',
  'pufa',
  'omega',
  'moisture',
  'caffeine',
  'taurine',
  'starch',
  'polyols',
  'folic',
  'niacin',
  'thiamine',
  'riboflavin',
  'biotin',
  'selenium',
  'copper',
  'manganese',
  'chloride',
  'lactose',
  'linoleic',
  'linolenic',
  'erythritol',
  'maltitol',
  'stevia',
];

_Name? _nameOf(String phrase) {
  final text = phrase.toLowerCase().replaceAll('0', 'o').replaceAll('1', 'l');
  final words = text.split(_wordEnd).where((w) => w.isNotEmpty).toList();
  final glued = words.join();
  bool has(String w) =>
      words.any((o) => _isWord(o, w)) || w.length > 4 && glued.contains(w);
  if (words.isEmpty || words.length > 9) return null;
  // One letter more or less and "saturated" would be its opposite.
  if (RegExp('(un|mono|poly|m[ou]n[ou]un)-?satur').hasMatch(glued)) {
    return _Name.other;
  }
  for (final o in _others) {
    if (o == 'iron' ? words.contains(o) : has(o)) return _Name.other;
  }
  if (has('trans')) return _Name.other;
  if ((has('energy') ||
      has('calories') ||
      has('calorie') ||
      words.contains('kcal'))) {
    if (words.contains('from')) return _Name.other;
    return _Name.energy;
  }
  if (has('saturated') ||
      has('saturates') ||
      words.contains('sfa') ||
      words.contains('sat')) {
    return _Name.satFat;
  }
  if (has('protein') || has('proteins')) return _Name.protein;
  if (has('sugars') || has('sugar')) {
    if (has('added')) return _Name.addedSugar;
    if (has('alcohol')) return _Name.other;
    // "Carbohydrate of which sugars" on one line belongs to the first word.
    if (!has('carbohydrate') && !has('carbohydrates')) return _Name.sugar;
  }
  if (has('carbohydrate') ||
      has('carbohydrates') ||
      words.contains('carbs') ||
      words.contains('carb')) {
    return _Name.carbs;
  }
  if (has('fibre') || has('fiber') || has('fibres')) return _Name.fiber;
  if (has('sodium')) return _Name.sodium;
  if (words.contains('salt')) return _Name.salt;
  if (words.contains('fat') ||
      words.contains('fats') ||
      words.contains('lipids') ||
      glued.endsWith('totalfat') ||
      RegExp(r'^[a-z]{3,6}fatg?$').hasMatch(glued) ||
      words.length == 2 &&
          has('total') &&
          _difference(words[1], 'fat', 1) < 2 ||
      glued == 'fatg' ||
      glued.startsWith('totalfat')) {
    return _Name.fat;
  }
  return null;
}

// A number and its unit. A reader takes O for 0 and l for 1 at times.
final _number = RegExp(
  r'([<>~(]?)\s*(\d[\dOo]*(?:\s?[.,·]\s?[\dOol]+)?|[Oo][.,·][\dOol]+|[.,]\d+|'
  r'(?<![A-Za-z])[OoC](?=\s?mc?g\b|\s?g\b))\s*'
  r'(k\.?\s?cal?s?|kca1|cals?|k\s?[jJ]|mg|mcg|[µu]g|ml|gms?|grams?|[gq]|%)?'
  r'(?![A-Za-z])',
  caseSensitive: false,
);
final _nothing = RegExp(
  r'\b(traces?|nil|zero|negligible|bdl|nd)\b',
  caseSensitive: false,
);
final _per100 = RegExp(
  r'(?<![\d.])1[0Oo]{2}(?!\d)\s*(g|m[l1I|])?',
  caseSensitive: false,
);
final _title = RegExp(
  r'nutrition\S*\s*(info|fact|value)|typical\s*value|p[ae]r\W{0,3}1[0Oo]{2}(?!\d)',
  caseSensitive: false,
);

/// Says that the numbers are for one serving, unlike "Servings per pack".
final _oneServing = RegExp(
  r'per\s*(serv|portion)|serving\s*size\W*1\b',
  caseSensitive: false,
);
final _serve = RegExp(
  r'serv|portion|per\s*(pack|sachet|bar|piece|biscuit|cup|unit)',
  caseSensitive: false,
);
final _percent = RegExp(
  r'%|\brda\b|\bgda\b|\brdi\b|\bdv\b|daily|guideline',
  caseSensitive: false,
);
final _grams = RegExp(
  r'(\d+(?:[.,]\d+)?)\s*(g|gms?|grams?|m[l1])\b',
  caseSensitive: false,
);

final _plain = RegExp(r'per\s*(\d{2,3})(?!\d)\s*(ml|g)?', caseSensitive: false);

/// One way to read a number, and how much must have gone wrong for it.
class _Reading {
  const _Reading(this.value, this.cost, this.from);

  final double value;
  final double cost;
  final _Number from;
}

/// The numbers of one column beside the names.
typedef _Match = ({Map<_Row, _Number> found, double cost, bool shifted});

class _Result {
  const _Result(this.reading, this.cost);

  static const none = _Result(LabelReading({}), 0);

  final LabelReading reading;
  final double cost;

  double get worth => reading.worth - cost;
}

class _Table {
  _Table(List<PrintedText> all) : _text = _level(all);

  final List<PrintedText> _text;
  final _rows = <_Row>[];
  final _numbers = <_Number>[];
  final _loose = <PrintedText>[];

  /// Names that have their number in the same piece of text.
  var _glued = 0;

  /// The height of a line of text in the table.
  double _line = 1;

  /// Turns the photo so that the lines are level.
  static List<PrintedText> _level(List<PrintedText> all) {
    final long = [
      for (final t in all)
        if (t.width > t.height * 2.5) t,
    ]..sort((a, b) => a.angle.compareTo(b.angle));
    if (long.isEmpty) return all;
    // The middle of all, where a long line counts more.
    final whole = long.fold(0.0, (s, t) => s + t.width);
    var sum = 0.0;
    var lean = 0.0;
    for (final t in long) {
      sum += t.width;
      if (sum * 2 >= whole) {
        lean = t.angle;
        break;
      }
    }
    return [for (final t in all) t.turned(lean)];
  }

  LabelReading read() {
    for (final t in _text) {
      _take(t);
    }
    final named = _rows.where((r) => r.name != _Name.other).toList();
    if (named.map((r) => r.name).toSet().length < 2) {
      return const LabelReading({});
    }
    final sizes = [for (final r in named) r.at.height]..sort();
    _line = sizes[sizes.length ~/ 2];
    _joinUnits();
    var best = _Result.none;
    final blocks = _blocks();
    // All rows together are only right when there is one table.
    final extra = blocks.length > 2 ? 6.0 : 1.0;
    for (final block in blocks) {
      final every = block.length == _rows.length ? 0.0 : -extra;
      for (final r in [_table(block), _sentence(block)]) {
        if (r.worth - every > best.worth) {
          best = _Result(r.reading, r.cost + every);
        }
      }
    }
    return best.reading;
  }

  /// Splits one piece into names and numbers.
  void _take(PrintedText t) {
    // 14.6 can look like I4.6.
    final s = t.text.replaceAllMapped(
      RegExp(r'(?<![A-Za-z])[Il|](?=\d)'),
      (_) => '1',
    );
    var from = 0;
    final named = _rows.length;
    var glued = false;
    void words(int to) {
      if (to <= from) return;
      final part = s.substring(from, to);
      if (part.trim().isEmpty) return;
      final at = t.part(from, to);
      final name = _nameOf(part);
      if (name != null) {
        _rows.add(_Row(name, at, part.toLowerCase()));
      } else {
        _loose.add(at);
      }
      for (final m in _nothing.allMatches(part)) {
        _numbers.add(
          _Number(
            0,
            'g',
            t.part(from + m.start, from + m.end),
            text: '0',
            less: true,
          ),
        );
      }
    }

    for (final m in _number.allMatches(s)) {
      // B12, E471 and "Omega 3" are names, not amounts.
      final last = m.start > 0 ? s[m.start - 1] : ' ';
      if (RegExp('[A-Za-z]').hasMatch(last) &&
          RegExp(r'\b[A-Za-z]$').hasMatch(s.substring(0, m.start))) {
        continue;
      }
      // "4. Protein" is the fourth line, not 4 g.
      if (m.start == 0 && RegExp(r'^\s*\d\s?[.)]\s?[A-Za-z]').hasMatch(s)) {
        continue;
      }
      final value = _valueOf(m[2]!);
      if (value == null) continue;
      words(m.start);
      if (_rows.length > named) glued = true;
      _numbers.add(
        _Number(
          value.$1,
          _unitOf(m[3]),
          t.part(m.start, m.end),
          text: value.$2,
          less: m[1] == '<',
        ),
      );
      from = m.end;
    }
    words(s.length);
    if (glued) _glued++;
  }

  static (double, String)? _valueOf(String raw) {
    var s = raw
        .replaceAll(RegExp(r'\s'), '')
        .replaceAll(RegExp('[OoC]'), '0')
        .replaceAll('l', '1')
        .replaceAll('·', '.');
    // 1,250 is a thousand and more, but 6,8 is a decimal.
    s = RegExp(r'^[1-9]\d?,\d{3}$').hasMatch(s)
        ? s.replaceAll(',', '')
        : s.replaceAll(',', '.');
    if (s.startsWith('.')) s = '0$s';
    // Nobody prints "03 g". The point got lost.
    if (RegExp(r'^0\d+$').hasMatch(s)) s = '0.${s.substring(1)}';
    final v = double.tryParse(s);
    return v == null || v > 10000000 ? null : (v, s);
  }

  static String _unitOf(String? raw) {
    final u = (raw ?? '').toLowerCase().replaceAll(RegExp(r'[\s.]'), '');
    if (u.startsWith('kc') || u.startsWith('cal')) return 'kcal';
    if (u.startsWith('gm') || u.startsWith('gram')) return 'g';
    if (u == 'q') return 'g';
    if (u == 'ug' || u == 'µg') return 'mcg';
    return u;
  }

  /// A "g" that stands a little apart is often a piece of its own, and looks
  /// like a 9 or a 0.
  void _joinUnits() {
    final alone = [
      for (final t in _loose)
        if (RegExp(r'^\s*[gqGaCOosS]\s*$').hasMatch(t.text)) t,
      for (final n in _numbers)
        if (n.unit.isEmpty && (n.text == '9' || n.text == '0')) n.at,
    ];
    final used = <PrintedText>{};
    for (var i = 0; i < _numbers.length; i++) {
      final n = _numbers[i];
      if (n.unit.isNotEmpty || used.contains(n.at)) continue;
      final right = n.at.x + n.at.width / 2;
      for (final t in alone) {
        if (t == n.at || used.contains(t)) continue;
        final gap = t.x - t.width / 2 - right;
        if ((t.y - n.at.y).abs() > _line * 0.5 ||
            gap < -_line * 0.5 ||
            gap > _line * 0.9) {
          continue;
        }
        used.add(t);
        _numbers[i] = _Number(n.value, 'g', n.at, text: n.text, less: n.less);
        break;
      }
    }
    _numbers.removeWhere((n) => used.contains(n.at));
    _loose.removeWhere(used.contains);
  }

  // ---- Which names belong to one table ----

  /// Some packets have two tables, one for each country. A name that comes a
  /// second time belongs to the other one.
  List<List<_Row>> _blocks() {
    final sorted = [..._rows]..sort((a, b) => a.at.y.compareTo(b.at.y));
    double left(_Row r) => r.at.x - r.at.width / 2;
    final titles = [
      for (final t in _text)
        if (_title.hasMatch(t.text)) t,
    ];
    bool titleBetween(_Row a, _Row b) => titles.any(
      (t) =>
          t.y > a.at.y + _line * 0.6 &&
          t.y < b.at.y - _line * 0.6 &&
          t.x + t.width / 2 > left(b) &&
          t.x - t.width / 2 < left(b) + _line * 10,
    );
    final out = <List<_Row>>[];
    for (final r in sorted) {
      List<_Row>? home;
      var near = double.infinity;
      for (final b in out) {
        if (r.name != _Name.other &&
            b.any(
              (o) =>
                  o.name == r.name &&
                  // The energy can have a row for kJ and one for kcal.
                  (r.name != _Name.energy || r.at.y - o.at.y > _line * 2.5),
            )) {
          continue;
        }
        final last = b.last;
        final down = r.at.y - last.at.y;
        final aside = b.map((o) => (left(o) - left(r)).abs()).reduce(math.min);
        if (down > _line * 7 || aside > _line * 7) continue;
        if (titleBetween(last, r)) continue;
        final d = down + aside;
        if (d < near) {
          near = d;
          home = b;
        }
      }
      if (home != null) {
        home.add(r);
      } else {
        out.add([r]);
      }
    }
    final whole = [
      for (final b in out)
        if (b.map((r) => r.name.field).nonNulls.toSet().length > 1) b,
    ];
    // A sentence can have everything on one line, far apart.
    return whole.length == 1 && whole.single.length == _rows.length
        ? whole
        : [...whole, sorted];
  }

  // ---- The table with columns ----

  _Result _table(List<_Row> rows) {
    final left = rows.map((r) => r.at.x - r.at.width / 2).reduce(math.min);
    final top = rows.first.at.y - _line * 1.2;
    final bottom = rows.last.at.y + _line * 1.2;
    // Where another table begins beside this one.
    var end = double.infinity;
    for (final r in _rows) {
      final l = r.at.x - r.at.width / 2;
      if (!rows.contains(r) &&
          r.at.y > top &&
          r.at.y < bottom &&
          l > left + _line * 7 &&
          rows.every((o) => o.at.x + o.at.width / 2 < l)) {
        end = math.min(end, l);
      }
    }
    final inside = [
      for (final n in _numbers)
        if (n.at.y > top - _line * 1.5 &&
            n.at.y < bottom + _line * 1.5 &&
            n.at.x > left &&
            n.at.x < end)
          n,
    ];
    final columns = [
      for (final c in _columns(inside))
        if (c.numbers.length > 1) c,
    ];
    final matched = <_Column, List<_Match>>{
      for (final c in columns)
        if (_matches(rows, c.numbers) case final m when m.isNotEmpty) c: m,
    };
    if (matched.isEmpty) return _Result.none;
    // Two numbers of something else on the packet are not a column.
    final longest = matched.values
        .map((m) => m.first.found.length)
        .reduce(math.max);
    matched.removeWhere((_, m) => m.first.found.length * 3 < longest);
    // A sentence above the table can have such a word too.
    final most = matched.values
        .map((m) => m.first.found.keys)
        .reduce((a, b) => b.length > a.length ? b : a);
    final first = most.map((r) => r.at.y).reduce(math.min) - _line * 1.2;
    _nameColumns(matched, first);
    return _choose(matched, first, left - _line * 3, end);
  }

  List<_Column> _columns(List<_Number> all) {
    // Two columns can touch, and are then read as one long number.
    final sizes = [for (final n in all) n.at.width]..sort();
    final usual = sizes.isEmpty ? 0.0 : sizes[sizes.length ~/ 2];
    final sorted = [
      for (final n in all)
        if (n.at.width < usual * 1.7 || n.text.length < 5) n,
    ]..sort((a, b) => a.at.x.compareTo(b.at.x));
    final long = [
      for (final n in all)
        if (!sorted.contains(n)) n,
    ];
    final out = <_Column>[];
    for (final n in sorted) {
      final l = n.at.x - n.at.width / 2;
      final r = n.at.x + n.at.width / 2;
      _Column? home;
      var most = 0.0;
      for (final c in out) {
        // Two numbers on one line are never in the same column.
        if (c.numbers.any((o) => (o.at.y - n.at.y).abs() < _line * 0.4)) {
          continue;
        }
        final shared = math.min(r, c.right) - math.max(l, c.left);
        final part = shared / math.min(r - l, c.right - c.left);
        if (part > 0.3 && part > most) {
          most = part;
          home = c;
        }
      }
      if (home != null) {
        home.numbers.add(n);
      } else {
        out.add(_Column([n]));
      }
    }
    final wide = [
      for (final c in out)
        if (c.numbers.length > 2) c,
    ]..sort((a, b) => a.x.compareTo(b.x));
    for (final n in long) {
      final over = [
        for (final c in wide)
          if (c.x > n.at.x - n.at.width / 2 && c.x < n.at.x + n.at.width / 2) c,
      ];
      if (over.length != 2 || n.at.at.length < n.text.length) {
        final home = over.firstOrNull;
        if (home != null) {
          home.numbers.add(n);
        } else {
          out.add(_Column([n]));
        }
        continue;
      }
      final border = (over[0].right + over[1].left) / 2;
      final part = (border - n.at.x) / n.at.width + 0.5;
      var cut = n.at.at.indexWhere((x) => x > part);
      if (cut < 1) cut = n.at.text.length ~/ 2;
      for (final (c, at) in [
        (over[0], n.at.part(0, cut)),
        (over[1], n.at.part(cut, n.at.text.length)),
      ]) {
        final m = _number.firstMatch(at.text);
        final v = m == null ? null : _valueOf(m[2]!);
        if (v == null) continue;
        c.numbers.add(_Number(v.$1, _unitOf(m![3]), at, text: v.$2));
      }
    }
    return out;
  }

  /// Finds the number that belongs to each row. A column can stand a little
  /// higher or lower than the names, more so further down, because packets
  /// bend. Shifts by a whole row are kept as other possible answers.
  List<_Match> _matches(List<_Row> rows, List<_Number> numbers) {
    final middle = rows.fold(0.0, (s, r) => s + r.at.y) / rows.length;
    final steps = [
      for (var i = 1; i < rows.length; i++) rows[i].at.y - rows[i - 1].at.y,
    ].where((d) => d > _line * 0.5).toList()..sort();
    final pitch = steps.isEmpty ? _line : steps[steps.length ~/ 2];
    final best = <int, _Match>{};
    for (var shift = -13; shift <= 13; shift++) {
      final kind = (shift / 10).round();
      for (var grow = -3; grow <= 3; grow++) {
        final found = <_Row, _Number>{};
        var cost = (shift - kind * 10).abs() * 0.04 + grow.abs() * 0.05;
        final free = {...numbers};
        for (final r in rows) {
          final y =
              r.at.y + shift * 0.1 * pitch + (r.at.y - middle) * grow * 0.02;
          _Number? near;
          var gap = 0.62 * math.min(_line, pitch);
          for (final n in free) {
            if (n.at.x < r.at.x) continue;
            final d = (n.at.y - y).abs();
            if (d < gap) {
              gap = d;
              near = n;
            }
          }
          if (near == null) {
            cost += r.name == _Name.other ? 0.2 : 0.8;
          } else {
            cost += gap / _line;
            if (_clashes(r.name, near.unit)) cost += 1.5;
            found[r] = near;
            free.remove(near);
          }
        }
        if (found.isEmpty) continue;
        if (cost < (best[kind]?.cost ?? double.infinity) - 1e-9) {
          best[kind] = (found: found, cost: cost, shifted: kind != 0);
        }
      }
    }
    if (best.isEmpty) return const [];
    final least = best.values.map((m) => m.cost).reduce(math.min);
    return [
      for (final e in best.entries)
        if (e.value.cost < least + 2.5)
          (
            found: e.value.found,
            cost: (e.value.cost - least) * 0.6 + (e.key == 0 ? 0 : 0.8),
            shifted: e.value.shifted,
          ),
    ]..sort((a, b) => a.cost.compareTo(b.cost));
  }

  static bool _clashes(_Name name, String unit) {
    final energy = unit == 'kcal' || unit == 'kj';
    if (name == _Name.energy) return unit == 'g' || unit == 'mg';
    return energy;
  }

  void _nameColumns(Map<_Column, List<_Match>> all, double top) {
    final head = [
      ..._loose.where((t) => t.y < top + _line * 2.2),
      for (final n in _numbers)
        if (n.at.y < top + _line * 0.6) n.at,
    ];
    // The title right above this table ends the one before it.
    PrintedText? title;
    for (final t in _text) {
      if (_title.hasMatch(t.text) &&
          t.y < top + _line * 2.2 &&
          t.y > top - _line * 9 &&
          t.y > (title?.y ?? double.negativeInfinity)) {
        title = t;
      }
    }
    final from = title == null ? top - _line * 9 : title.y - _line * 2.5;
    final columns = all.keys.toList()..sort((a, b) => a.x.compareTo(b.x));
    for (var i = 0; i < columns.length; i++) {
      final c = columns[i];
      final l = i == 0
          ? c.left - _line * 2
          : (columns[i - 1].right + c.left) / 2;
      final r = i == columns.length - 1
          ? c.right + _line * 4
          : (columns[i + 1].left + c.right) / 2;
      final found = all[c]!.first.found.values;
      final own = {for (final n in found) n.at};
      final above = [
        for (final t in head)
          if (t.x > l && t.x < r && t.y > from && !own.contains(t)) t,
      ]..sort((a, b) => a.y.compareTo(b.y));
      _describe(c, above.map((t) => t.text).join(' '));
      final percent = found.where((n) => n.unit == '%').length;
      if (percent * 2 > found.length) c.kind = _Kind.percent;
    }
    // "100 g" with one digit wrong, when another column is for a serving.
    if (columns.every((c) => c.kind != _Kind.per100) &&
        columns.any((c) => c.kind == _Kind.serving && c.grams == null)) {
      for (final c in columns) {
        final g = c.grams;
        if (g != null && g > 100 && g < 200) c.kind = _Kind.per100;
      }
    }
    // Without a heading of its own, while the packet only talks of servings.
    final values = columns.where((c) => c.kind != _Kind.percent);
    if (values.length == 1 &&
        values.first.kind == _Kind.unknown &&
        !_hasHundred &&
        _lines.any(_oneServing.hasMatch)) {
      values.first.kind = _Kind.serving;
    }
  }

  void _describe(_Column c, String head) {
    final hundred = _per100.firstMatch(head);
    if (_percent.hasMatch(head) && hundred == null) {
      c.kind = _Kind.percent;
    } else if (hundred != null) {
      c.kind = _Kind.per100;
      c.liquid = (hundred[1] ?? '').toLowerCase().startsWith('m');
    } else {
      final g = _grams.firstMatch(head) ?? _plain.firstMatch(head);
      final v = g == null ? null : _valueOf(g[1]!)?.$1;
      if (v != null && v >= 2 && v <= 500) {
        c.kind = _Kind.serving;
        c.grams = v;
        c.liquid = (g![2] ?? '').toLowerCase().startsWith('m');
      } else if (_serve.hasMatch(head)) {
        c.kind = _Kind.serving;
      }
    }
  }

  // ---- What the whole label says ----

  /// All text by lines, from top to bottom.
  late final List<String> _lines = () {
    final sorted = [..._text]..sort((a, b) => a.y.compareTo(b.y));
    final rows = <List<PrintedText>>[];
    for (final t in sorted) {
      final last = rows.lastOrNull;
      if (last != null && t.y - last.first.y < _line * 0.55) {
        last.add(t);
      } else {
        rows.add([t]);
      }
    }
    return [
      for (final r in rows)
        (r..sort((a, b) => a.x.compareTo(b.x)))
            .map((t) => t.text)
            .join(' ')
            .replaceAll(RegExp(r'(?<=\d)[oO](?=\s?(g|m[l1])\b)'), '0'),
    ];
  }();

  static const _noUnit = r'(?![\d.,%])';

  /// Weights that were printed without a unit, as far as could be read.
  final _guessed = <double>{};

  /// How much one serving weighs, as far as the label says so. Several
  /// answers are possible, the likeliest first.
  late final List<double> _servings = () {
    final out = <double>[];
    void add(String? raw, {bool guess = false}) {
      final v = raw == null ? null : _valueOf(raw)?.$1;
      if (v == null || v < 2 || v > 500 || v == 100 || out.contains(v)) return;
      out.add(v);
      if (guess) _guessed.add(v);
    }

    const weight = r'(\d+(?:[.,]\d+)?)\s*(?:g|gms?|grams?|m[l1])\b';
    for (final pattern in [
      r'(?:serv\w*\s*(?:size|quantity)|portion|per\s*pack)[^%]{0,30}?' + weight,
      r's\w{2,5}ing\s*s\w{2,3}[^%]{0,30}?' + weight,
      r'(?:serv\w*|size)[^\d%]{0,24}' + weight,
      r'\bper\s*' + weight,
      r'(?:serv\w*|size)\W{0,3}(\d{2,3})' + _noUnit,
      r'\(\s*' + weight + r'\s*\)',
    ]) {
      for (final l in _lines) {
        for (final m in RegExp(pattern, caseSensitive: false).allMatches(l)) {
          final raw = m[1]!;
          // Without a unit, "12 g" may have been read as 129.
          final guess = m.groupCount < 1 || pattern.endsWith(_noUnit);
          if (guess && raw.length > 2 && raw.endsWith('9')) {
            add(raw.substring(0, raw.length - 1), guess: true);
          } else {
            add(raw, guess: guess);
          }
        }
      }
    }
    return out;
  }();

  /// Whether some table on the packet is for 100 g or 100 ml.
  late final bool _hasHundred = _lines.any(
    (l) => RegExp(
      r'p[ae]r\W{0,3}1[0Oo]{2}(?!\d)|/\s?1[0Oo]{2}\s?(?:g|ml)',
      caseSensitive: false,
    ).hasMatch(l),
  );

  /// Whether the text near the table says "per 100 g". The group is the unit.
  RegExpMatch? _saysHundred(double top, {double from = 0, double? to}) {
    final near = [
      for (final t in _text)
        if (t.y > top - _line * 9 &&
            t.y < top + _line * 4 &&
            t.x + t.width / 2 > from &&
            t.x - t.width / 2 < (to ?? double.infinity))
          t.text,
    ].join(' ');
    return RegExp(
      r'(?:p[ae]r|/|every|values?|amount|of)\W{0,3}1[0Oo]{2}(?!\d)\s*(g|m[l1I|])?',
      caseSensitive: false,
    ).firstMatch(near);
  }

  // ---- Choosing the numbers ----

  _Result _choose(
    Map<_Column, List<_Match>> all,
    double top,
    double left,
    double end,
  ) {
    int filled(_Column c) =>
        all[c]!.first.found.keys.where((r) => r.name.field != null).length;
    final amounts = [
      for (final c in all.keys)
        if (c.kind != _Kind.percent) c,
    ]..sort((a, b) => filled(b).compareTo(filled(a)));
    if (amounts.isEmpty) return _Result.none;
    final says = _saysHundred(top, from: left, to: end);

    var best = _Result.none;
    void offer(
      _Column values, {
      _Column? serving,
      double? grams,
      double scale = 1,
      double cost = 0,
      bool unsure = false,
      bool liquid = false,
      bool perServing = false,
    }) {
      for (final m in all[values]!) {
        for (final o
            in serving == null ? const <_Match?>[null] : all[serving]!) {
          final r = _resolve(
            m.found,
            other: o?.found,
            ratio: grams == null ? 1 : 100 / grams,
            scale: scale,
            unsure: unsure,
            shifted: m.shifted,
          );
          if (r == null) continue;
          final out = _Result(
            LabelReading(
              r.$1,
              servingGrams: grams ?? _servings.firstOrNull,
              liquid: liquid,
              perServing: perServing,
            ),
            r.$2 + m.cost + (o?.cost ?? 0) * 0.5 + cost,
          );
          if (out.worth > best.worth) best = out;
        }
      }
    }

    // The columns that can stand for the same food in two amounts.
    for (final a in amounts.take(3)) {
      final hundred = a.kind == _Kind.per100;
      final alone = amounts.length == 1;
      final serves = a.kind == _Kind.serving;
      final sure = hundred || says != null && !serves;
      final liquid = hundred
          ? a.liquid
          : (says?[1] ?? '').toLowerCase().startsWith('m');
      // On its own, for 100 g.
      offer(
        a,
        cost: hundred ? 0 : (serves ? 4 : (sure ? 0.5 : 2)),
        unsure: !sure,
        liquid: liquid,
        perServing: serves,
      );
      // With a column for a serving to compare with.
      for (final b in amounts.take(3)) {
        if (b == a || b.kind == _Kind.per100) continue;
        for (final g in {?b.grams, ..._servings.take(3)}) {
          offer(
            a,
            serving: b,
            grams: g,
            cost:
                (hundred ? 0 : (serves ? 2 : 0.4)) +
                (b.kind == _Kind.serving ? 0 : 0.2),
            unsure: !hundred,
            liquid: liquid,
          );
        }
      }
      // Only for a serving.
      if (!hundred) {
        for (final (i, g) in {?a.grams, ..._servings.take(3)}.indexed) {
          offer(
            a,
            grams: g,
            scale: 100 / g,
            cost:
                (_hasHundred ? 6 : 1.6) +
                (serves ? 0 : (says != null ? 2.5 : (alone ? 0.6 : 1.2))) +
                i * 0.4,
            unsure: _hasHundred || _guessed.contains(g),
            liquid: a.liquid,
          );
        }
      }
    }
    return best;
  }

  /// All ways to read the numbers of a column, by what they stand for.
  static Map<LabelField, List<_Reading>> _readings(Map<_Row, _Number> column) {
    final grams = [
      for (final e in column.entries)
        if (e.key.name != _Name.energy) e.value,
    ];
    final withUnit = [
      for (final n in grams)
        if (n.unit == 'g') n,
    ];
    // When most numbers end in 9, it is the "g" behind them.
    final nines = grams.where((n) => n.unit.isEmpty && n.text.endsWith('9'));
    final units =
        withUnit.isNotEmpty ||
        grams.any((n) => n.unit == 'mg') ||
        nines.length > 3 && nines.length * 2 > grams.length;
    final points = withUnit.where((n) => n.decimals > 0).length;
    final usual = withUnit.isEmpty
        ? null
        : (points * 2 >= withUnit.where((n) => n.value > 0).length && points > 0
              ? 1
              : 0);
    final out = <LabelField, List<_Reading>>{};
    void add(LabelField f, double v, double cost, _Number n) {
      final all = out.putIfAbsent(f, () => []);
      // A second row with the same name counts a little less.
      final later = all.any((r) => r.from != n) ? 0.5 : 0.0;
      all.add(_Reading(v, cost + later, n));
    }

    final hasSodium = column.keys.any((r) => r.name == _Name.sodium);
    for (final e in column.entries) {
      final name = e.key.name;
      final n = e.value;
      final v = n.value;
      final words = e.key.words;
      final whole = !n.text.contains('.');
      if (n.unit == '%') continue;
      if (name == _Name.energy) {
        final kj = n.unit == 'kj';
        final perhaps =
            n.unit.isEmpty &&
            RegExp(r'k\s?j').hasMatch(words) &&
            !words.contains('cal');
        if (kj || perhaps) {
          add(LabelField.kcal, v / 4.184, kj ? 0.3 : 0.1, n);
        } else {
          final odd = n.unit == 'g' || n.unit == 'mg' ? 1.5 : 0.0;
          add(LabelField.kcal, v, odd, n);
          if (n.unit.isEmpty) add(LabelField.kcal, v / 4.184, 1.2, n);
          if (whole) add(LabelField.kcal, v / 10, 1.8, n);
          if (whole && v > 9000) add(LabelField.kcal, v / 100, 1.8, n);
        }
        continue;
      }
      final LabelField field;
      var k = 1.0;
      var wrong = 0.0;
      switch (name) {
        case _Name.salt:
          if (hasSodium) continue;
          field = LabelField.sodium;
          // Salt in grams, unless the packet says otherwise.
          final inMg =
              n.unit == 'mg' ||
              n.unit.isEmpty && RegExp(r'\bmg\b').hasMatch(words);
          k = (inMg ? 1 : 1000) / 2.5;
        case _Name.sodium:
          field = LabelField.sodium;
          final inGrams =
              n.unit == 'g' ||
              n.unit.isEmpty && RegExp(r'\bg\b|\bgms?\b').hasMatch(words);
          if (inGrams) k = 1000;
        case _Name.addedSugar || _Name.other || _Name.energy:
          continue;
        default:
          field = name.field!;
          if (n.unit == 'mg') k = 0.001;
          if (n.unit == 'mg' || n.unit == 'mcg') wrong = 1;
      }
      if (field == LabelField.sodium) {
        add(field, v * k, name == _Name.salt ? 0.3 : 0, n);
        continue;
      }
      final odd = n.unit == 'kcal' || n.unit == 'kj' ? 1.5 : wrong;
      // "6.8 g" is often read as 6.89.
      if (n.unit.isEmpty &&
          (n.text.length > 1 && n.text.endsWith('9') ||
              n.text.endsWith('8') && n.decimals > (usual ?? 2))) {
        final short = _valueOf(n.text.substring(0, n.text.length - 1));
        if (short != null) {
          final left = short.$2.contains('.')
              ? short.$2.length - short.$2.indexOf('.') - 1
              : 0;
          final strong =
              units && (usual == null ? n.decimals > 1 : left == usual);
          add(field, short.$1 * k, strong ? 0 : (units ? 0.6 : 1), n);
          add(field, v * k, strong ? 0.7 : 0, n);
          if (whole && v >= 100) add(field, short.$1 * k / 10, 1.3, n);
          continue;
        }
      }
      add(field, v * k, odd, n);
      if (v == 0) continue;
      if (whole) {
        add(field, v * k / 10, odd + (v > 100 ? 0.8 : 1.3), n);
        if (v > 100) add(field, v * k / 100, odd + 1.4, n);
      } else {
        add(field, v * k / 10, odd + 2.6, n);
        add(field, v * k * 10, odd + 2.6, n);
      }
    }
    return out;
  }

  /// Chooses the reading of every number that explains the label best, and
  /// marks what stays uncertain.
  static (Map<LabelField, LabelValue>, double)? _resolve(
    Map<_Row, _Number> column, {
    required double ratio,
    required double scale,
    required bool unsure,
    bool shifted = false,
    Map<_Row, _Number>? other,
  }) {
    final ways = _readings(column);
    if (ways.isEmpty) return null;
    final others = other == null
        ? const <LabelField, List<_Reading>>{}
        : _readings(other);

    // How well a value for 100 g goes with the one for a serving. A serving
    // is rounded, so a small one is less exact. Null when there is none.
    bool? agrees(LabelField f, double v) {
      final all = others[f];
      if (all == null) return null;
      final room = f == LabelField.kcal || f == LabelField.sodium ? 1.0 : 0.11;
      return all.any(
        (o) =>
            o.cost < 1 &&
            (o.value * ratio - v).abs() <=
                math.max(room * ratio * 0.6, v * 0.04) + 0.05,
      );
    }

    double costOf(LabelField f, _Reading r) =>
        r.cost +
        switch (agrees(f, r.value)) {
          true => -0.35,
          false => 0.9,
          null => 0,
        };

    List<(double, _Reading?)> options(LabelField f) {
      final all = [
        for (final r in ways[f] ?? const <_Reading>[]) (costOf(f, r), r),
      ]..sort((a, b) => a.$1.compareTo(b.$1));
      return all.isEmpty ? [(0, null)] : all.take(9).toList();
    }

    final fibers = options(LabelField.fiber);
    final fiber = (fibers.first.$2?.value ?? 0).clamp(0.0, 60.0);
    var best = double.infinity;
    var fits = false;
    final chosen = <LabelField, _Reading?>{};
    for (final (ce, e) in options(LabelField.kcal)) {
      for (final (cp, p) in options(LabelField.protein)) {
        for (final (cc, c) in options(LabelField.carbs)) {
          for (final (cf, f) in options(LabelField.fat)) {
            var cost = ce + cp + cc + cf;
            if (cost >= best) continue;
            var ok = false;
            if (e != null && p != null && c != null && f != null) {
              final sum = p.value + c.value + f.value;
              ok =
                  _fits(e.value, p.value, c.value, f.value, fiber) &&
                  sum * scale <= 106 &&
                  e.value * scale <= 910;
              if (!ok) {
                final want = _energyOf(p.value, c.value, f.value);
                final off = (want - e.value).abs() / math.max(want, e.value);
                cost += 2.2 + off * 2 + (sum * scale > 106 ? 1 : 0);
              }
            } else {
              for (final r in [p, c, f]) {
                if (r != null && r.value * scale > 101) cost += 2;
              }
              // What is there cannot give more energy than the whole.
              final least = _energyOf(
                p?.value ?? 0,
                math.max(0, (c?.value ?? 0) - fiber),
                f?.value ?? 0,
              );
              if (e != null && least > e.value * 1.08 + 8) cost += 2.2;
            }
            if (cost >= best) continue;
            best = cost;
            fits = ok;
            chosen
              ..[LabelField.kcal] = e
              ..[LabelField.protein] = p
              ..[LabelField.carbs] = c
              ..[LabelField.fat] = f;
          }
        }
      }
    }
    if (best == double.infinity) return null;
    void part(LabelField f, LabelField? whole) {
      final most = whole == null ? null : chosen[whole]?.value;
      var least = double.infinity;
      for (final (c, r) in options(f)) {
        if (r == null) continue;
        final cost = c + (most != null && r.value > most + 0.051 ? 1.6 : 0);
        if (cost < least) {
          least = cost;
          chosen[f] = r;
        }
      }
      if (least < double.infinity) best += least * 0.4;
    }

    part(LabelField.sugar, LabelField.carbs);
    part(LabelField.satFat, LabelField.fat);
    part(LabelField.fiber, null);
    part(LabelField.sodium, null);

    // Two columns that say the same leave no doubt about what they stand for.
    var agreed = 0;
    for (final f in LabelReading.main) {
      final r = chosen[f];
      if (r != null && r.value > 0 && agrees(f, r.value) == true) agreed++;
    }
    // A number that had to be changed to fit makes the others uncertain.
    final bent = LabelReading.main.any((f) => (chosen[f]?.cost ?? 0) > 0.9);
    final open = (unsure || shifted || bent) && agreed < 3;

    final out = <LabelField, LabelValue>{};
    for (final f in LabelField.values) {
      final r = chosen[f];
      if (r == null) continue;
      final same = agrees(f, r.value);
      final weak = r.from.at.score < 0.6 && same != true;
      out[f] = LabelValue(
        r.value * scale,
        doubtful: open || weak || r.cost > 0.25 || same == false,
      );
    }
    // A reading that goes with nothing is not worth much.
    return (_judged(out), best + (fits ? 0 : 0.5));
  }

  // ---- A label that is one long sentence ----

  _Result _sentence(List<_Row> rows) {
    final aside = [
      for (var i = 1; i < rows.length; i++)
        if ((rows[i].at.y - rows[i - 1].at.y).abs() < _line * 0.6) i,
    ];
    if (_glued < 2 && aside.length < 2) return _Result.none;
    final top = rows.first.at.y - _line * 1.2;
    int reading(PrintedText a, PrintedText b) {
      final row = (a.y / (_line * 0.7)).round() - (b.y / (_line * 0.7)).round();
      return row != 0 ? row : a.x.compareTo(b.x);
    }

    final parts = <(PrintedText, _Row?, _Number?)>[
      for (final r in rows) (r.at, r, null),
      for (final n in _numbers)
        if (n.at.y > top && n.at.y < rows.last.at.y + _line * 2.5)
          (n.at, null, n),
    ]..sort((a, b) => reading(a.$1, b.$1));
    final found = <_Row, _Number>{};
    _Row? open;
    for (final (_, row, number) in parts) {
      if (row != null) {
        open = row;
      } else if (open != null && number!.unit != '%') {
        found[open] = number;
        open = null;
      }
    }
    // The calories are often printed larger, and a little off the line.
    for (final r in rows) {
      if (r.name != _Name.energy || found[r]?.unit == '%') continue;
      if (found.keys.any((o) => o.name == _Name.energy)) break;
      _Number? near;
      var gap = _line * 1.6;
      for (final n in _numbers) {
        final d = (n.at.y - r.at.y).abs();
        if (n.unit == '%' || n.at.x < r.at.x || n.value < 1 || d >= gap) {
          continue;
        }
        if (n.unit.isEmpty || n.unit == 'kcal') {
          gap = d;
          near = n;
        }
      }
      if (near != null) found[r] = near;
    }
    if (found.length < 3) return _Result.none;
    // Only what stands over this table counts, not over one beside it.
    final says = _saysHundred(
      top,
      from: rows.map((r) => r.at.x - r.at.width / 2).reduce(math.min),
      to: found.values.map((n) => n.at.x + n.at.width / 2).reduce(math.max),
    );
    var best = _Result.none;
    void offer(double? grams, double cost, {bool unsure = false}) {
      final scale = grams == null ? 1.0 : 100 / grams;
      final r = _resolve(found, ratio: 1, scale: scale, unsure: unsure);
      if (r == null) return;
      final out = _Result(
        LabelReading(
          r.$1,
          servingGrams: grams ?? _servings.firstOrNull,
          liquid: (says?[1] ?? '').toLowerCase().startsWith('m'),
          perServing:
              grams == null &&
              says == null &&
              _text.any((t) => t.text.toLowerCase().contains('serv')),
        ),
        r.$2 + cost + 1,
      );
      if (out.worth > best.worth) best = out;
    }

    offer(null, says == null ? 2 : 0, unsure: says == null);
    if (says == null) {
      for (final (i, g) in _servings.take(3).indexed) {
        offer(g, (_hasHundred ? 6 : 1.6) + i * 0.4, unsure: _hasHundred);
      }
    }
    return best;
  }
}
