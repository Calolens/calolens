import 'package:meta/meta.dart';

/// Household measures the app understands.
enum PortionUnit {
  gram('g'),
  ml('ml'),
  piece('piece'),
  katori('katori'),
  bowl('bowl'),
  cup('cup'),
  glass('glass'),
  plate('plate'),
  ladle('ladle'),
  tablespoon('tbsp'),
  teaspoon('tsp'),
  slice('slice'),
  serving('serving');

  const PortionUnit(this.id);

  /// Stable name used in data files, prompts and the database.
  final String id;

  bool get isWeight => this == gram || this == ml;

  static PortionUnit? parse(String? text) {
    if (text == null) return null;
    final t = text.trim().toLowerCase();
    return _synonyms[t] ??
        (t.endsWith('s') ? _synonyms[t.substring(0, t.length - 1)] : null);
  }

  /// Reads an amount as someone says it, also "6 oz" or "1 kg", which become
  /// grams. Null when the unit is not known.
  static (double, PortionUnit)? read(double amount, String? text) {
    if (parse(text) case final u?) return (amount, u);
    final t = text?.trim().toLowerCase().replaceAll('.', '') ?? '';
    final (factor, unit) =
        _weights[t] ??
        (t.endsWith('s') ? _weights[t.substring(0, t.length - 1)] : null) ??
        (0.0, gram);
    return factor == 0 ? null : (amount * factor, unit);
  }

  static const _weights = {
    'kg': (1000.0, gram),
    'kilo': (1000.0, gram),
    'kilogram': (1000.0, gram),
    'किलो': (1000.0, gram),
    'കിലോ': (1000.0, gram),
    'oz': (28.349523125, gram),
    'ounce': (28.349523125, gram),
    'lb': (453.59237, gram),
    'pound': (453.59237, gram),
    'l': (1000.0, ml),
    'litre': (1000.0, ml),
    'liter': (1000.0, ml),
    'लीटर': (1000.0, ml),
    'fl oz': (29.5735295625, ml),
    'fluid ounce': (29.5735295625, ml),
  };

  static final Map<String, PortionUnit> _synonyms = {
    for (final u in PortionUnit.values) u.id: u,
    'gm': gram,
    'gram': gram,
    'grams': gram,
    'ഗ്രാം': gram,
    'ग्राम': gram,
    'millilitre': ml,
    'milliliter': ml,
    'pc': piece,
    'pcs': piece,
    'no': piece,
    'nos': piece,
    'small bowl': katori,
    'vati': katori,
    'katora': katori,
    'कटोरी': katori,
    'tumbler': glass,
    'गिलास': glass,
    'ഗ്ലാസ്': glass,
    'कप': cup,
    'കപ്പ്': cup,
    'கப்': cup,
    'प्लेट': plate,
    'പ്ലേറ്റ്': plate,
    'spoon': tablespoon,
    'tablespoon': tablespoon,
    'teaspoon': teaspoon,
    'चम्मच': teaspoon,
    'portion': serving,
  };
}

/// The weight of one household measure of one food.
@immutable
class Serving {
  const Serving(this.unit, this.grams, {this.label});

  final PortionUnit unit;
  final double grams;

  /// A more exact description, for example "medium piece, 12 cm".
  final String? label;

  Map<String, Object?> toJson() => {
    'unit': unit.id,
    'grams': grams,
    if (label != null) 'label': label,
  };

  static Serving? fromJson(Map<String, Object?> j) {
    final unit = PortionUnit.parse(j['unit'] as String?);
    final grams = j['grams'];
    if (unit == null || grams is! num || grams <= 0) return null;
    return Serving(unit, grams.toDouble(), label: j['label'] as String?);
  }

  @override
  bool operator ==(Object other) =>
      other is Serving &&
      unit == other.unit &&
      grams == other.grams &&
      label == other.label;

  @override
  int get hashCode => Object.hash(unit, grams, label);
}

/// Typical weights for foods with no measured serving. These are rough, so a
/// portion based on them is marked less certain.
const genericUnitGrams = <PortionUnit, double>{
  PortionUnit.gram: 1,
  PortionUnit.ml: 1,
  PortionUnit.piece: 50,
  PortionUnit.katori: 150,
  PortionUnit.bowl: 250,
  PortionUnit.cup: 200,
  PortionUnit.glass: 200,
  PortionUnit.plate: 250,
  PortionUnit.ladle: 60,
  PortionUnit.tablespoon: 15,
  PortionUnit.teaspoon: 5,
  PortionUnit.slice: 30,
  PortionUnit.serving: 150,
};

/// The portion steps offered to decision models and on the review screen.
const portionSteps = <double>[0.25, 0.5, 1, 1.5, 2, 3];

/// Grams outside this span are rejected or flagged for the user.
const minPortionGrams = 1.0;
const maxPortionGrams = 2000.0;

/// An amount in a household measure, resolved to grams.
@immutable
class Portion {
  const Portion({
    required this.quantity,
    required this.unit,
    required this.grams,
    this.measured = true,
  });

  /// Resolves [quantity] of [unit] using a food's own [servings] first, then
  /// [guess], a rough weight of one unit, then the generic weights.
  factory Portion.resolve(
    double quantity,
    PortionUnit unit,
    List<Serving> servings, {
    double? guess,
  }) {
    if (unit.isWeight) {
      return Portion(quantity: quantity, unit: unit, grams: quantity);
    }
    for (final s in servings) {
      if (s.unit == unit) {
        return Portion(
          quantity: quantity,
          unit: unit,
          grams: quantity * s.grams,
        );
      }
    }
    // A katori holds 150 ml and a US cup 237 ml.
    if (unit == PortionUnit.katori) {
      for (final s in servings) {
        if (s.unit == PortionUnit.cup) {
          return Portion(
            quantity: quantity,
            unit: unit,
            grams: (quantity * s.grams * 150 / 237).roundToDouble(),
          );
        }
      }
    }
    // "One serving" means the first household measure listed for the food.
    if (unit == PortionUnit.serving && servings.isNotEmpty) {
      final s = servings.first;
      return Portion(
        quantity: quantity,
        unit: s.unit,
        grams: quantity * s.grams,
      );
    }
    return Portion(
      quantity: quantity,
      unit: unit,
      grams: quantity * (guess ?? genericUnitGrams[unit]!),
      measured: false,
    );
  }

  final double quantity;
  final PortionUnit unit;
  final double grams;

  /// False when the weight is a guess or came from [genericUnitGrams].
  final bool measured;

  bool get isPlausible => grams >= minPortionGrams && grams <= maxPortionGrams;

  /// Whether another gram estimate disagrees enough to ask the user.
  bool disagreesWith(double? otherGrams) {
    if (otherGrams == null || otherGrams <= 0 || grams <= 0) return false;
    final ratio = grams > otherGrams ? grams / otherGrams : otherGrams / grams;
    return ratio > 1.6;
  }
}
