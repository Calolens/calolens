import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/icons.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/whole_words.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/signed_line.dart';
import 'drawings.dart';
import 'guide.dart';

/// All guides, in the order they are best read.
class GuidesScreen extends ConsumerWidget {
  const GuidesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    return AppPage(
      title: l.guides,
      children: [
        Text(l.guidesIntro, style: context.text.bodyLarge),
        if (!ref.watch(guidesTranslatedProvider)) ...[
          const SizedBox(height: Gap.x9),
          Text(l.guidesInEnglish, style: context.text.bodySmall),
        ],
        const SizedBox(height: Gap.x26),
        for (final g in GuideId.values)
          Padding(
            padding: const EdgeInsets.only(bottom: Gap.x7),
            child: RowTile(
              icon: context.largeText ? null : g.icon,
              title: g.title(l),
              note: switch (ref.watch(guideProvider(g)).value) {
                final guide? => l.guideMinutes('${guide.minutes}'),
                null => null,
              },
              onTap: () => context.push(g.path),
            ),
          ),
        const SizedBox(height: Gap.x18),
        Text(l.notMedical, style: context.text.bodySmall),
      ],
    );
  }
}

/// One guide, from its main point to the studies behind it.
class GuideScreen extends ConsumerStatefulWidget {
  const GuideScreen(this.id, {super.key});

  final GuideId id;

  @override
  ConsumerState<GuideScreen> createState() => _GuideScreenState();
}

class _GuideScreenState extends ConsumerState<GuideScreen> {
  var _studies = false;

  @override
  Widget build(BuildContext context) {
    final l = context.l, id = widget.id;
    final guide = ref.watch(guideProvider(id));
    final next = GuideId.values.elementAtOrNull(id.index + 1);
    final translated = ref.watch(guidesTranslatedProvider);
    return AppPage(
      title: l.guide,
      children: switch (guide) {
        AsyncValue(:final value?) => [
          Semantics(
            header: true,
            child: WholeWords(id.title(l), style: context.text.displaySmall),
          ),
          if (!translated) ...[
            const SizedBox(height: Gap.x9),
            Text(l.guidesInEnglish, style: context.text.bodySmall),
          ],
          const SizedBox(height: Gap.x18),
          // English reads from left to right on a page of any direction.
          Directionality(
            textDirection: translated
                ? Directionality.of(context)
                : TextDirection.ltr,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AskBox(child: Text(value.key, style: context.text.titleMedium)),
                for (final p in value.parts) _part(context, p),
                const SizedBox(height: Gap.x42),
                AccordionRow(
                  icon: context.largeText ? null : AppIcons.book,
                  title: l.guideStudies,
                  open: _studies,
                  onToggle: () => setState(() => _studies = !_studies),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: Gap.x18,
                    children: [for (final s in value.studies) _Study(s)],
                  ),
                ),
              ],
            ),
          ),
          if (next != null) ...[
            const SizedBox(height: Gap.x7),
            RowTile(
              icon: context.largeText ? null : next.icon,
              title: next.title(l),
              note: l.guideNext,
              onTap: () => context.pushReplacement(next.path),
            ),
          ],
          const SizedBox(height: Gap.x18),
          Text(l.notMedical, style: context.text.bodySmall),
        ],
        // The text is part of the app, so this lasts a moment.
        _ => const [],
      },
    );
  }

  Widget _part(BuildContext context, GuidePart part) {
    Widget below(double gap, Widget child) => Padding(
      padding: EdgeInsets.only(top: gap),
      child: child,
    );
    return switch (part) {
      GuideHeading(:final text) => SectionTitle(text),
      GuideText(:final text) => below(
        Gap.x9,
        Text(text, style: context.text.bodyLarge),
      ),
      GuidePoint(:final text) => below(
        Gap.x9,
        SignedLine(AppIcons.check, text, large: true),
      ),
      GuideWarning(:final text) => below(
        Gap.x18,
        AskBox(color: Hue.problem, child: SignedLine(AppIcons.warning, text)),
      ),
      final GuideFoods p => below(Gap.x18, FoodTable(p)),
      final GuideBars p => below(Gap.x18, AmountBars(p)),
      GuideSteps(:final steps) => below(Gap.x18, StepList(steps)),
      final GuideDrawing p => below(Gap.x18, GuidePicture(p)),
    };
  }
}

/// A study, what it found, and the way to it.
class _Study extends StatelessWidget {
  const _Study(this.study);

  final Study study;

  Future<void> _open(BuildContext context) async {
    if (!await launchUrl(study.page, mode: LaunchMode.externalApplication) &&
        context.mounted) {
      showMessage(context, '${study.page}');
    }
  }

  @override
  Widget build(BuildContext context) => Semantics(
    link: true,
    child: InkWell(
      borderRadius: Radii.nav,
      onTap: () => _open(context),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: Gap.x9,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: Gap.x4,
              children: [
                Text(study.found, style: context.text.bodyMedium),
                Text(
                  '${study.title}. ${study.where}',
                  style: context.text.bodySmall,
                ),
              ],
            ),
          ),
          const Icon(AppIcons.external, size: 18),
        ],
      ),
    ),
  );
}
