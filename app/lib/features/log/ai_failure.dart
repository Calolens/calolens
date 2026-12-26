import 'package:ai_core/ai_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/surfaces.dart';

/// One way out of a problem.
typedef WayOut = ({IconData icon, String label, VoidCallback onTap});

/// Says what went wrong, why, and what to do next. The first step is the best
/// one and black, the others are quiet.
class ProblemCard extends StatelessWidget {
  const ProblemCard({
    required this.title,
    required this.text,
    super.key,
    this.icon = AppIcons.warning,
    this.detail,
    this.steps = const [],
  });

  final String title;
  final String text;
  final IconData icon;

  /// The provider's own words.
  final String? detail;
  final List<WayOut> steps;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    child: Sticker(
      color: Hue.problem,
      padding: const EdgeInsets.all(Gap.x18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            liveRegion: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: Gap.x7,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: Gap.x9,
                  children: [
                    Icon(icon, size: 22),
                    Expanded(
                      child: Text(title, style: context.text.titleMedium),
                    ),
                  ],
                ),
                Text(text, style: context.text.bodyMedium),
                if (detail != null)
                  Text(
                    detail!,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.bodySmall?.copyWith(
                      color: Hue.obsidian,
                    ),
                  ),
              ],
            ),
          ),
          if (steps.isNotEmpty) ...[
            const SizedBox(height: Gap.x13),
            Wrap(
              spacing: Gap.x7,
              runSpacing: Gap.x7,
              children: [
                for (final (i, s) in steps.indexed)
                  if (i == 0)
                    FilledButton.icon(
                      style: _pill,
                      onPressed: s.onTap,
                      icon: Icon(s.icon),
                      label: Text(s.label),
                    )
                  else
                    OutlinedButton.icon(
                      style: _pill,
                      onPressed: s.onTap,
                      icon: Icon(s.icon),
                      label: Text(s.label),
                    ),
              ],
            ),
          ],
        ],
      ),
    ),
  );
}

/// Room above and below a label that takes two lines.
final _pill = smallPill.copyWith(
  padding: const WidgetStatePropertyAll(
    EdgeInsets.symmetric(horizontal: Gap.x18, vertical: Gap.x9),
  ),
);

/// Brings the top of the page into view, where a problem is told.
void showTop(BuildContext context) {
  final page = PrimaryScrollController.maybeOf(context);
  if (page == null || !page.hasClients) return;
  final time = Motion.of(context, Motion.move);
  time == Duration.zero
      ? page.jumpTo(0)
      : page.animateTo(0, duration: time, curve: Motion.curve).ignore();
}

/// Says why a provider failed and offers the best next step. The app never
/// sends the meal to a second provider by itself.
class AiFailure extends StatelessWidget {
  const AiFailure({
    required this.error,
    required this.provider,
    super.key,
    this.offlineIcon = AppIcons.phone,
    this.offlineLabel,
    this.onOffline,
    this.onRetry,
    this.retryLabel,
  });

  final Object error;
  final String provider;

  /// What this phone can do without the provider.
  final IconData offlineIcon;
  final String? offlineLabel;
  final VoidCallback? onOffline;

  /// Offered only for problems that can go away by themselves.
  final VoidCallback? onRetry;
  final String? retryLabel;

  @override
  Widget build(BuildContext context) {
    final l = context.l, e = AiException.from(error);
    final setup =
        e.kind == AiErrorKind.auth ||
        e.kind == AiErrorKind.payment ||
        e.kind == AiErrorKind.modelNotFound;
    final passing =
        !setup &&
        e.kind != AiErrorKind.refused &&
        e.kind != AiErrorKind.tooLarge &&
        e.kind != AiErrorKind.notFood;
    // The provider's own page shows this card too, and is already the place
    // to fix the key.
    final atSetup = GoRouterState.of(context).uri.path.startsWith('/ai');
    return ProblemCard(
      icon: e.kind == AiErrorKind.network ? AppIcons.offline : AppIcons.warning,
      title: switch (e.kind) {
        AiErrorKind.auth => l.failedKey,
        AiErrorKind.payment => l.failedCredit,
        AiErrorKind.rateLimited => l.failedBusy,
        AiErrorKind.modelNotFound => l.failedModel,
        AiErrorKind.network => l.failedNetwork,
        AiErrorKind.timeout => l.failedSlow,
        AiErrorKind.noSpeech => l.failedSpeech,
        _ => l.failedOther,
      },
      text: l.aiError(e, provider),
      detail: e.kind == AiErrorKind.network ? null : e.detail,
      steps: [
        if (setup && !atSetup)
          (
            icon: AppIcons.settings,
            label: l.openAiSettings,
            onTap: () => context.push('/ai'),
          ),
        if (onOffline != null && offlineLabel != null)
          (icon: offlineIcon, label: offlineLabel!, onTap: onOffline!),
        if (passing && onRetry != null)
          (
            icon: AppIcons.repeat,
            label: retryLabel ?? l.tryAgain,
            onTap: onRetry!,
          ),
      ],
    );
  }
}
