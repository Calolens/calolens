import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/icons.dart';
import '../../core/language.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/surfaces.dart';

/// Puts the app in another language, or in that of the phone when [to] is null.
/// The summary follows where it can, and stays as it is where it cannot.
Future<void> chooseLanguage(WidgetRef ref, AppLanguage? to) async {
  Feel.select();
  final now = ref.read(summaryLanguageProvider);
  await ref
      .read(settingsProvider.notifier)
      .change((s) => s.inLanguage(to?.code, summaries: null));
  if (ref.read(appLanguageProvider).summaries == null) {
    await ref
        .read(settingsProvider.notifier)
        .change((s) => s.copyWith(language: now));
  }
}

/// Every language of the app. One tap changes it at once, also on this page.
class LanguageScreen extends ConsumerWidget {
  const LanguageScreen({super.key});

  Future<void> _report(BuildContext context, AppLanguage language) async {
    final page = Uri.https('github.com', '/Calolens/calolens/issues/new', {
      'title': 'Translation into ${language.english}: ',
    });
    if (!await launchUrl(page, mode: LaunchMode.externalApplication) &&
        context.mounted) {
      showMessage(context, '$page');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final now = ref.watch(appLanguageProvider);
    final chosen = ref.watch(settingsProvider.select((s) => s.appLanguage));
    final summary = summaryName(ref.watch(summaryLanguageProvider));
    final stays = now.summaries == null
        ? l.languageSummaryStays(summary)
        : null;
    return AppPage(
      title: l.appLanguage,
      children: [
        Text(l.languageChanges, style: context.text.bodyMedium),
        const SizedBox(height: Gap.x9),
        Text(l.languageByAi, style: context.text.bodySmall),
        const SizedBox(height: Gap.x26),
        _Choice(
          name: l.languageAuto,
          note: [
            if (chosen == null) ...[now.name, ?stays],
          ].join('\n'),
          on: chosen == null,
          onTap: () => chooseLanguage(ref, null),
        ),
        for (final a in appLanguages)
          _Choice(
            language: a,
            name: a.name,
            note: [
              if (a.english != a.name) a.english,
              if (a.code == chosen) ?stays,
            ].join('\n'),
            on: a.code == chosen,
            onTap: () => chooseLanguage(ref, a),
          ),
        const SizedBox(height: Gap.x26),
        RowTile(
          icon: AppIcons.chat,
          title: l.languageReport,
          trailing: const Icon(AppIcons.external, size: 21),
          onTap: () => _report(context, now),
        ),
      ],
    );
  }
}

class _Choice extends StatelessWidget {
  const _Choice({
    required this.name,
    required this.note,
    required this.on,
    required this.onTap,
    this.language,
  });

  final AppLanguage? language;
  final String name;
  final String note;
  final bool on;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final code = language?.code;
    return Padding(
      padding: const EdgeInsets.only(bottom: Gap.x7),
      child: Semantics(
        button: true,
        selected: on,
        inMutuallyExclusiveGroup: true,
        child: Pressable(
          borderRadius: Radii.card,
          color: on ? Hue.bone : Colors.transparent,
          scale: 0.985,
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: Gap.x55),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: Gap.x18,
                vertical: Gap.x9,
              ),
              child: Row(
                spacing: Gap.x13,
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          locale: language?.locale,
                          // The sign at the end of a name stays there.
                          textDirection: switch (code) {
                            null => null,
                            'ur' || 'ks' => TextDirection.rtl,
                            _ => TextDirection.ltr,
                          },
                          // Its own script, with the room that script needs.
                          style: code == null
                              ? context.text.titleMedium
                              : themeFor(code).textTheme.titleMedium,
                        ),
                        if (note.isNotEmpty)
                          Text(note, style: context.text.bodySmall),
                      ],
                    ),
                  ),
                  if (language?.beta ?? false)
                    Tag(context.l.languageBeta, color: Hue.yellow),
                  // The room stays free, so that no name moves.
                  Opacity(
                    opacity: on ? 1 : 0,
                    child: const Icon(AppIcons.check, size: 22),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
