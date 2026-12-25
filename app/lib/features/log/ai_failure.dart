import 'package:ai_core/ai_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/text.dart';
import '../../widgets/common.dart';

/// Says why a provider failed and what the user can do. The app never sends
/// the meal to a second provider by itself.
class AiFailure extends StatelessWidget {
  const AiFailure({
    required this.error,
    required this.provider,
    super.key,
    this.offlineLabel,
    this.onOffline,
  });

  final Object error;
  final String provider;
  final String? offlineLabel;
  final VoidCallback? onOffline;

  @override
  Widget build(BuildContext context) {
    final e = AiException.from(error);
    final setup =
        e.kind == AiErrorKind.auth ||
        e.kind == AiErrorKind.payment ||
        e.kind == AiErrorKind.modelNotFound;
    return AskBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.l.aiError(e, provider)),
          if (e.detail != null && e.kind != AiErrorKind.network)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                e.detail!,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          if (setup || offlineLabel != null) const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (setup)
                OutlinedButton(
                  onPressed: () => context.push('/ai'),
                  child: Text(context.l.openAiSettings),
                ),
              if (offlineLabel != null)
                OutlinedButton(
                  onPressed: onOffline,
                  child: Text(offlineLabel!),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
