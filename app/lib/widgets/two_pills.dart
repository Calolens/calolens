import 'package:material_ui/material_ui.dart';

import '../core/theme.dart';

/// Two buttons at the bottom of a page. The best one is first where a thumb
/// is: right, or on top when they stack.
class TwoPills extends StatelessWidget {
  const TwoPills(this.first, this.second, {super.key});

  final Widget first;
  final Widget second;

  @override
  Widget build(BuildContext context) => context.largeText
      ? Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Gap.x7,
          children: [first, second],
        )
      // Equal halves, unless a word needs more than its half.
      : Table(
          defaultVerticalAlignment: TableCellVerticalAlignment.intrinsicHeight,
          columnWidths: const {
            0: IntrinsicColumnWidth(flex: 1),
            1: FixedColumnWidth(Gap.x9),
            2: IntrinsicColumnWidth(flex: 1),
          },
          children: [
            TableRow(children: [second, const SizedBox.shrink(), first]),
          ],
        );
}
