import 'dart:math' as math;

import 'package:food_core/food_core.dart';
import 'package:material_ui/material_ui.dart';

import '../core/text.dart';

/// Text that gets smaller when its longest word is wider than the space, so
/// that no word is broken in the middle on a small phone with large text.
class WholeWords extends StatelessWidget {
  const WholeWords(this.text, {super.key, this.style});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final style = DefaultTextStyle.of(context).style.merge(this.style);
    final scaler = MediaQuery.textScalerOf(context);
    return LayoutBuilder(
      builder: (context, box) {
        // One word per line, so the width is that of the longest word.
        final words = TextPainter(
          text: TextSpan(
            text: text.replaceAll(RegExp(r'\s+'), '\n'),
            style: style,
          ),
          textDirection: Directionality.of(context),
          textScaler: scaler,
        )..layout();
        final fit = math.min(1, box.maxWidth / (words.width + 1));
        words.dispose();
        return Text(
          text,
          style: style.copyWith(fontSize: style.fontSize! * fit),
        );
      },
    );
  }
}

/// How much smaller text must be so that every label fits into [width] on one
/// line. All labels of a control then keep one size.
double sharedFit(
  BuildContext context,
  Iterable<String> labels,
  TextStyle style,
  double width,
) {
  final lines = TextPainter(
    text: TextSpan(text: labels.join('\n'), style: style),
    textDirection: Directionality.of(context),
    textScaler: MediaQuery.textScalerOf(context),
  )..layout();
  final fit = math.min(1.0, width / (lines.width + 1));
  lines.dispose();
  return fit;
}

/// "1 katori, 150 g", where the number never loses its "g" to the next line.
String portionText(BuildContext context, Portion p) => context.l
    .portion(p.quantity, p.unit, p.grams)
    .replaceAll(RegExp(r' (?=g$)'), '\u00a0');
