import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import 'quick_match.dart';

/// Explains Quick match and downloads or removes its model.
class QuickMatchCard extends ConsumerWidget {
  const QuickMatchCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, s = ref.watch(quickMatchProvider);
    final model = ref.read(quickMatchProvider.notifier);
    final mb = (quickMatchBytes / 1e6).round();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            Text(l.quickMatch, style: context.text.titleMedium),
            Text(l.quickMatchBody),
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
                    icon: const Icon(Icons.download_outlined),
                    label: Text(l.quickMatchGet(mb)),
                  ),
                ],
              ),
              QuickMatchLoading(:final progress) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8,
                children: [
                  LinearProgressIndicator(value: progress),
                  Text(l.downloaded((progress * 100).round(), mb)),
                  TextButton(onPressed: model.cancel, child: Text(l.cancel)),
                ],
              ),
              QuickMatchReady() => TextButton.icon(
                onPressed: model.remove,
                icon: const Icon(Icons.delete_outline),
                label: Text(l.quickMatchRemove(mb)),
              ),
            },
          ],
        ),
      ),
    );
  }
}
