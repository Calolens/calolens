import 'package:material_ui/material_ui.dart';

import '../core/icons.dart';
import '../core/theme.dart';

/// A sign in front of a sentence, level with its first line at any text size.
class SignedLine extends StatelessWidget {
  const SignedLine(
    this.icon,
    this.text, {
    super.key,
    this.small = false,
    this.large = false,
    this.fill = true,
    this.size = 18,
  });

  final IconData icon;
  final String text;
  final bool small;

  /// In the size of an article.
  final bool large;

  /// False to take only the width of the text.
  final bool fill;

  /// Of the sign.
  final double size;

  @override
  Widget build(BuildContext context) {
    final style = small
        ? context.text.bodySmall!.copyWith(color: Hue.obsidian)
        : large
        ? context.text.bodyLarge!
        : context.text.bodyMedium!;
    final line =
        MediaQuery.textScalerOf(context).scale(style.fontSize!) * style.height!;
    return Row(
      mainAxisSize: fill ? MainAxisSize.max : MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: small ? Gap.x7 : Gap.x9,
      children: [
        SizedBox(
          height: line,
          child: Icon(icon, size: size),
        ),
        Flexible(
          fit: fill ? FlexFit.tight : FlexFit.loose,
          child: Text(text, style: style),
        ),
      ],
    );
  }
}

/// A problem under a field. A screen reader tells it as soon as it is there.
class ProblemLine extends StatelessWidget {
  const ProblemLine(this.text, {super.key, this.small = false});

  final String text;
  final bool small;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: SignedLine(AppIcons.warning, text, small: small),
  );
}
