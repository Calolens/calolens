import 'package:meta/meta.dart';

import 'portion.dart';

/// One item found in a typed or spoken meal.
@immutable
class ParsedItem {
  const ParsedItem(this.name, {this.quantity, this.unit});

  final String name;

  /// Null when the user gave no amount.
  final double? quantity;
  final PortionUnit? unit;

  @override
  bool operator ==(Object other) =>
      other is ParsedItem &&
      name == other.name &&
      quantity == other.quantity &&
      unit == other.unit;

  @override
  int get hashCode => Object.hash(name, quantity, unit);

  @override
  String toString() => 'ParsedItem($name, $quantity, ${unit?.id})';
}

const _numberWords = <String, double>{
  'a': 1, 'an': 1, 'one': 1, 'two': 2, 'three': 3, 'four': 4, 'five': 5, //
  'six': 6, 'seven': 7, 'eight': 8, 'nine': 9, 'ten': 10,
  'half': 0.5, 'quarter': 0.25,
  // Hindi
  'ek': 1, 'do': 2, 'teen': 3, 'char': 4, 'chaar': 4, 'paanch': 5,
  'aadha': 0.5, 'adha': 0.5, 'dedh': 1.5, 'dhai': 2.5,
  'एक': 1, 'दो': 2, 'तीन': 3, 'चार': 4, 'पांच': 5, 'पाँच': 5, 'छह': 6,
  'आधा': 0.5, 'आधी': 0.5, 'डेढ़': 1.5, 'ढाई': 2.5,
  // Malayalam
  'oru': 1, 'randu': 2, 'moonnu': 3, 'naalu': 4, 'anchu': 5,
  'ഒരു': 1, 'ഒന്ന്': 1, 'രണ്ട്': 2, 'രണ്ടു': 2, 'മൂന്ന്': 3, 'മൂന്നു': 3,
  'നാല്': 4, 'നാലു': 4, 'അഞ്ച്': 5, 'അഞ്ചു': 5, 'അര': 0.5,
  // Tamil
  'rendu': 2, 'moonu': 3,
  'ஒரு': 1, 'ஒன்று': 1, 'இரண்டு': 2, 'ரெண்டு': 2, 'மூன்று': 3, 'மூணு': 3,
  'நான்கு': 4, 'நாலு': 4, 'ஐந்து': 5, 'அரை': 0.5,
};

const _fractions = {'½': 0.5, '¼': 0.25, '¾': 0.75, '⅓': 1 / 3, '⅔': 2 / 3};

final _separators = RegExp(
  r'\s*(?:[,;\n+&]|\s(?:and|plus|aur|اور|und|with a side of|और|तथा|പിന്നെ|മറ്റും|மற்றும்)\s)\s*',
  caseSensitive: false,
);

final _filler = RegExp(
  r'^(?:i\s+(?:had|ate|have|drank)|had|ate|for\s+(?:breakfast|lunch|dinner|snack)|some|the|of)\s+',
  caseSensitive: false,
);

/// Splits simple meal text such as "2 idli, sambar and 1 katori dal" into
/// items, without any AI. Longer sentences are better left to an LLM.
List<ParsedItem> parseMealText(String text) {
  final clean = _asciiDigits(text)
      .replaceAll(RegExp(r'[.।]\s*$'), '')
      // "1,5 cups" is one and a half. "2,3 vada" is not a number.
      .replaceAllMapped(
        RegExp(r'(?<!\d)(\d),(5|25|75)(?!\d)'),
        (m) => '${m[1]}.${m[2]}',
      );
  final items = <ParsedItem>[];
  for (final part in clean.split(_separators)) {
    final item = _parsePart(part);
    if (item != null) items.add(item);
  }
  return items;
}

ParsedItem? _parsePart(String part) {
  var s = part.trim();
  for (var next = s.replaceFirst(_filler, ''); next != s;) {
    s = next.trim();
    next = s.replaceFirst(_filler, '');
  }
  if (s.isEmpty) return null;

  double? quantity;
  PortionUnit? unit;

  final m = RegExp(
    r'^(\d+)\s*/\s*(\d+)|^(\d+(?:\.\d+)?)\s*([½¼¾⅓⅔])?|^([½¼¾⅓⅔])',
  ).firstMatch(s);
  if (m != null) {
    if (m[1] != null) {
      final d = double.parse(m[2]!);
      if (d != 0) quantity = double.parse(m[1]!) / d;
    } else if (m[3] != null) {
      quantity = double.parse(m[3]!) + (_fractions[m[4]] ?? 0);
    } else {
      quantity = _fractions[m[5]];
    }
    s = s.substring(m.end).trim();
    // "2 x idli"
    s = s.replaceFirst(RegExp(r'^[x×]\s+'), '');
  }

  var words = s.split(RegExp(r'\s+'));
  if (quantity == null && words.length > 1) {
    final n = _numberWords[words.first.toLowerCase()];
    if (n != null) {
      quantity = n;
      words = words.sublist(1);
      // "half a katori", "one and a half" is left to the LLM.
      if (words.length > 1 && (words.first == 'a' || words.first == 'an')) {
        words = words.sublist(1);
      }
    }
  }

  // Units come before the food ("1 katori dal"), one or two words long.
  if (words.length > 1) {
    for (final len in const [2, 1]) {
      if (words.length <= len) continue;
      final said = words.take(len).join(' ');
      // "Pound cake" is no weight.
      final read =
          PortionUnit.parse(said) == null && words[len].toLowerCase() == 'cake'
          ? null
          : PortionUnit.read(quantity ?? 1, said);
      if (read != null && (quantity != null || read.$1 == 1)) {
        (quantity, unit) = read;
        words = words.sublist(len);
        break;
      }
    }
  }
  if (words.length > 1 && words.first.toLowerCase() == 'of') {
    words = words.sublist(1);
  }
  final name = words.join(' ').trim();
  // "a glass of" with nothing after it.
  if (name.isEmpty || name.toLowerCase() == 'of') return null;
  if (quantity != null && (quantity <= 0 || quantity > 5000)) quantity = null;
  return ParsedItem(name, quantity: quantity, unit: unit);
}

/// Converts Devanagari, Malayalam, Tamil, Telugu, Kannada, Bengali and other
/// Indic digits to ASCII.
String _asciiDigits(String s) {
  const zeros = [
    0x0966, 0x09E6, 0x0A66, 0x0AE6, 0x0B66, 0x0BE6, 0x0C66, 0x0CE6, 0x0D66, //
    0x0660, 0x06F0, // Arabic and Urdu
  ];
  final out = StringBuffer();
  for (final r in s.runes) {
    var c = r;
    for (final z in zeros) {
      if (r >= z && r <= z + 9) c = 0x30 + r - z;
    }
    out.writeCharCode(c);
  }
  return out.toString();
}
