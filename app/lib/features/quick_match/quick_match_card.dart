import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import 'quick_match.dart';

/// Explains Quick match and downloads or removes its model.
class QuickMatchCard extends ConsumerStatefulWidget {
  const QuickMatchCard({super.key});

  @override
  ConsumerState<QuickMatchCard> createState() => _QuickMatchCardState();
}

class _QuickMatchCardState extends ConsumerState<QuickMatchCard> {
  /// Null until the user opens or closes the row.
  bool? _open;

  @override
  Widget build(BuildContext context) {
    final l = context.l, s = ref.watch(quickMatchProvider);
    final model = ref.read(quickMatchProvider.notifier);
    final mb = (quickMatchBytes / 1e6).round();
    final (note, needsYou) = switch (s) {
      QuickMatchAbsent(failed: true) => (l.quickMatchStopped, true),
      QuickMatchAbsent() => (l.quickMatchOffer, false),
      QuickMatchLoading(:final progress) => (
        l.downloaded((progress * 100).round(), mb),
        true,
      ),
      QuickMatchReady() => (l.quickMatchOn, false),
    };
    final open = _open ?? needsYou;
    // A card inside a card has little room for large words.
    final pill = context.largeText
        ? smallPill.copyWith(
            padding: const WidgetStatePropertyAll(
              EdgeInsets.symmetric(horizontal: Gap.x18, vertical: Gap.x9),
            ),
          )
        : null;
    return AccordionRow(
      roomy: true,
      icon: context.largeText ? null : AppIcons.phone,
      title: l.quickMatch,
      note: note,
      open: open,
      onToggle: () => setState(() => _open = !open),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Gap.x13,
        children: [
          if (s is! QuickMatchAbsent || !s.failed)
            Text(l.quickMatchBody, style: context.text.bodyMedium),
          ...switch (s) {
            QuickMatchAbsent(:final problem?) => [
              Semantics(
                liveRegion: true,
                child: AskBox.problem(
                  switch (problem) {
                    DownloadProblem.stopped => l.quickMatchFailed,
                    DownloadProblem.full => l.quickMatchFull(mb),
                    DownloadProblem.damaged => l.quickMatchDamaged,
                  },
                  actions: [
                    FilledButton.icon(
                      style: pill,
                      onPressed: model.download,
                      icon: const Icon(AppIcons.download),
                      label: Text(
                        problem == DownloadProblem.damaged
                            ? l.downloadSize(mb)
                            : l.continueDownload,
                      ),
                    ),
                    if (problem != DownloadProblem.damaged)
                      OutlinedButton(
                        style: pill,
                        onPressed: model.remove,
                        child: Text(
                          l.cancelDownload,
                          textAlign: TextAlign.center,
                        ),
                      ),
                  ],
                ),
              ),
            ],
            QuickMatchAbsent() => [
              Text(l.quickMatchAskBody, style: context.text.bodySmall),
              OutlinedButton.icon(
                onPressed: model.download,
                icon: const Icon(AppIcons.download),
                label: Text(l.downloadSize(mb)),
              ),
            ],
            QuickMatchLoading(:final progress) => [
              Bar(value: progress),
              Text(note, style: context.text.titleMedium),
              OutlinedButton(onPressed: model.cancel, child: Text(l.cancel)),
            ],
            QuickMatchReady() => [
              OutlinedButton.icon(
                onPressed: () async {
                  if (await confirm(
                    context,
                    title: l.quickMatchRemoveTitle,
                    body: l.quickMatchRemoveBody(mb),
                    action: l.remove,
                  )) {
                    await model.remove();
                  }
                },
                icon: const Icon(AppIcons.delete),
                label: Text(l.quickMatchRemove(mb)),
              ),
            ],
          },
        ],
      ),
    );
  }
}
