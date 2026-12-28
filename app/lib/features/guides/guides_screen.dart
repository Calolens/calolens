import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/feel.dart';
import '../../core/icons.dart';
import '../../core/language.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/whole_words.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/signed_line.dart';
import 'drawings.dart';
import 'guide.dart';

/// The languages of the guides, and below them what is written in the chosen
/// one. The rest of the app keeps its own.
class _InGuideLanguage extends ConsumerWidget {
  const _InGuideLanguage({required this.builder});

  final List<Widget> Function(BuildContext) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final code = ref.watch(guideLanguageProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: Gap.x7,
          children: [
            for (final c in guideLanguages)
              Semantics(
                inMutuallyExclusiveGroup: true,
                child: ChoiceChip(
                  label: Text(languageOf(c).name),
                  selected: c == code,
                  onSelected: (_) {
                    if (c == code) return;
                    Feel.select();
                    ref
                        .read(settingsProvider.notifier)
                        .change((s) => s.copyWith(guideLanguage: c));
                  },
                ),
              ),
          ],
        ),
        const SizedBox(height: Gap.x13),
        // This also sets the direction in which the words run.
        Localizations.override(
          context: context,
          locale: Locale(code),
          delegates: localizationDelegates,
          child: Theme(
            data: themeFor(code),
            child: Builder(
              builder: (context) => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: builder(context),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// All guides, in the order they are best read.
class GuidesScreen extends ConsumerWidget {
  const GuidesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => AppPage(
    title: context.l.guides,
    children: [_InGuideLanguage(builder: (context) => _list(context, ref))],
  );

  List<Widget> _list(BuildContext context, WidgetRef ref) {
    final l = context.l;
    return [
      Text(l.guidesIntro, style: context.text.bodyLarge),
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
    ];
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
  Widget build(BuildContext context) => AppPage(
    title: context.l.guide,
    children: [
      _InGuideLanguage(
        builder: (context) => switch (ref.watch(guideProvider(widget.id))) {
          AsyncValue(:final value?) => _guide(context, value),
          // The text is part of the app, so this lasts a moment.
          _ => const [],
        },
      ),
    ],
  );

  List<Widget> _guide(BuildContext context, Guide guide) {
    final l = context.l, id = widget.id;
    final next = GuideId.values.elementAtOrNull(id.index + 1);
    return [
      Semantics(
        header: true,
        child: WholeWords(id.title(l), style: context.text.displaySmall),
      ),
      const SizedBox(height: Gap.x18),
      AskBox(child: Text(guide.key, style: context.text.titleMedium)),
      for (final p in guide.parts) _part(context, p),
      const SizedBox(height: Gap.x42),
      AccordionRow(
        icon: context.largeText ? null : AppIcons.book,
        title: l.guideStudies,
        open: _studies,
        onToggle: () => setState(() => _studies = !_studies),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Gap.x18,
          children: [for (final s in guide.studies) _Study(s)],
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
    ];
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
