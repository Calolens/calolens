import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/controls.dart';
import 'guide.dart';

/// The way to a guide, on the page where its question comes up.
class GuideLink extends StatelessWidget {
  const GuideLink(this.guide, {super.key});

  final GuideId guide;

  @override
  Widget build(BuildContext context) => RowTile(
    icon: context.largeText ? null : guide.icon,
    title: guide.title(context.l),
    note: context.l.guide,
    onTap: () => context.push(guide.path),
  );
}
