import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/surfaces.dart';
import 'quick_match.dart';

/// Explains Quick match and downloads or removes its model.
class QuickMatchCard extends ConsumerWidget {
  const QuickMatchCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, s = ref.watch(quickMatchProvider);
    final model = ref.read(quickMatchProvider.notifier);
    final mb = (quickMatchBytes / 1e6).round();
    return PaperCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Text(l.quickMatch, style: context.text.titleMedium),
          Text(l.quickMatchBody, style: context.text.bodyMedium),
          switch (s) {
            QuickMatchAbsent(:final failed) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                if (failed) Text(l.quickMatchFailed),
                OutlinedButton.icon(
                  onPressed: () async {
                    if (await confirm(
                      context,
                      title: l.quickMatchAskTitle(mb),
                      body: l.quickMatchAskBody,
                      action: l.download,
                    )) {
                      await model.download();
                    }
                  },
                  icon: const Icon(AppIcons.download),
                  label: Text(l.quickMatchGet(mb)),
                ),
              ],
            ),
            QuickMatchLoading(:final progress) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                Bar(value: progress, color: Hue.carbon),
                Text(
                  l.downloaded((progress * 100).round(), mb),
                  style: context.text.bodySmall,
                ),
                TextButton(onPressed: model.cancel, child: Text(l.cancel)),
              ],
            ),
            QuickMatchReady() => OutlinedButton.icon(
              onPressed: model.remove,
              icon: const Icon(AppIcons.delete),
              label: Text(l.quickMatchRemove(mb)),
            ),
          },
        ],
      ),
    );
  }
}
