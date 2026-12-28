import 'dart:math' as math;

import 'package:food_core/food_core.dart';
import 'package:material_ui/material_ui.dart';

import '../core/text.dart';
import '../core/units.dart';

/// Text that gets smaller when its longest word is wider than the space, so
/// that no word is broken in the middle on a small phone with large text.
class WholeWords extends StatelessWidget {
  const WholeWords(this.text, {super.key, this.style});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final style = DefaultTextStyle.of(context).style.merge(this.style);
    return LayoutBuilder(
      builder: (context, box) {
        final fit = sharedFit(context, words(text), style, box.maxWidth);
        return Text(
          text,
          style: style.copyWith(fontSize: style.fontSize! * fit),
        );
      },
    );
  }
}

Iterable<String> words(String text) => text.split(RegExp(r'\s+'));

/// The space [text] takes on one line, or over more lines within [width].
Size textSize(
  BuildContext context,
  String text,
  TextStyle style, {
  double width = double.infinity,
}) {
  final p = TextPainter(
    text: TextSpan(text: text, style: style),
    // The same letters can be wider in another language.
    locale: Localizations.maybeLocaleOf(context),
    textDirection: Directionality.of(context),
    textScaler: MediaQuery.textScalerOf(context),
  )..layout(maxWidth: width);
  final size = p.size;
  p.dispose();
  return size;
}

/// How much smaller text must be so that every label fits into [width] on one
/// line. All labels of a control then keep one size.
double sharedFit(
  BuildContext context,
  Iterable<String> labels,
  TextStyle style,
  double width,
) {
  final longest = textSize(context, labels.join('\n'), style).width;
  // Letters do not shrink by exactly the same share.
  return math.min(1, width / (longest * 1.03 + 1));
}

/// "1 katori, 150 g", where the number never loses its "g" to the next line.
String portionText(BuildContext context, Portion p) => context.l
    .portion(context.units, p.quantity, p.unit, p.grams)
    .replaceAll(RegExp(r' (?=(g|ml|oz|fl oz)$)'), '\u00a0')
    .replaceAll('fl oz', 'fl\u00a0oz');
