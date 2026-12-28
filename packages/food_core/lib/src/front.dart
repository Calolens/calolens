import 'dart:math' as math;

import 'printed_text.dart';

final _amount = RegExp(
  r'(\d\s*(g|gm|gms|kg|ml|l|ltr|cal|kcal|%|rs|n|pcs|pieces)\b|^[\W\d]+$|₹|®.*®)',
  caseSensitive: false,
);

/// Words on the front of a packet that are not its name.
final _claims = RegExp(
  r'\b(net|wt|weight|qty|quantity|mrp|free|new|serving|suggestion|contains?|'
  r'no added|rich in|source of|high in|best before|fssai|lic|made with|'
  r'made from|extra|off|offer|per serve|energy|flavou?rs?|www|com)\b',
  caseSensitive: false,
);

/// The likely name of a product from the text on its front: the largest words
/// that are not a weight or a claim. Null when there are none.
String? suggestName(List<PrintedText> texts) {
  final words = [
    for (final t in texts)
      if (t.score > 0.5 &&
          t.text.trim().length > 2 &&
          RegExp(r'[A-Za-z]{3}').hasMatch(t.text) &&
          !_amount.hasMatch(t.text) &&
          !_claims.hasMatch(t.text))
        t,
  ]..sort((a, b) => b.height.compareTo(a.height));
  if (words.isEmpty) return null;
  final tall = words.first.height;
  // The brand and the product are the two or three largest things.
  final large =
      [
        for (final w in words)
          if (w.height > tall * 0.45) w,
      ].take(3).toList()..sort((a, b) {
        final apart = a.y - b.y;
        return apart.abs() > math.min(a.height, b.height) * 0.6
            ? apart.compareTo(0)
            : a.x.compareTo(b.x);
      });
  final seen = <String>{};
  final name = large
      .expand(
        (w) => w.text.replaceAll(RegExp(r"[^A-Za-z0-9&'\- ]"), ' ').split(' '),
      )
      .where((w) => w.isNotEmpty && seen.add(w.toLowerCase()))
      .map(_title)
      .join(' ')
      .trim();
  if (name.length < 3) return null;
  return name.length > 60 ? name.substring(0, 60).trimRight() : name;
}

String _title(String w) => w.length > 1 && w == w.toUpperCase()
    ? w[0] + w.substring(1).toLowerCase()
    : w;
