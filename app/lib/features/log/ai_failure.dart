import 'package:ai_core/ai_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/phone_settings.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/pill_label.dart';
import '../../widgets/surfaces.dart';
import 'summary.dart';

/// One way out of a problem.
typedef WayOut = ({IconData icon, String label, VoidCallback onTap});

/// Where the camera or the microphone can be allowed.
WayOut phoneSettingsStep(BuildContext context, [VoidCallback? then]) => (
  icon: AppIcons.settings,
  label: context.l.openPhoneSettings,
  onTap: () {
    openPhoneSettings().ignore();
    then?.call();
  },
);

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
    this.color = Hue.problem,
  });

  final String title;
  final String text;
  final IconData icon;

  /// The provider's own words.
  final String? detail;
  final List<WayOut> steps;

  /// Blue when nothing failed and there only is a next step.
  final Color color;

  @override
  Widget build(BuildContext context) {
    final style = context.text.titleMedium!;
    final line =
        MediaQuery.textScalerOf(context).scale(style.fontSize!) * style.height!;
    return SizedBox(
      width: double.infinity,
      child: Sticker(
        color: color,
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
                      // Level with the first line at any text size.
                      SizedBox(height: line, child: Icon(icon, size: 22)),
                      Expanded(child: Text(title, style: style)),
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
                      FilledButton(
                        style: _pill,
                        onPressed: s.onTap,
                        child: PillLabel(s.icon, s.label),
                      )
                    else
                      OutlinedButton(
                        style: _pill,
                        onPressed: s.onTap,
                        child: PillLabel(s.icon, s.label),
                      ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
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
    required this.onSettled,
    super.key,
    this.tries = 1,
    this.instead,
    this.onRetry,
    this.retryLabel,
  });

  final Object error;
  final String provider;

  /// Back from the AI settings, where the cause may be gone.
  final VoidCallback onSettled;

  /// How many times in a row this failed.
  final int tries;

  /// What works without trying the same again.
  final WayOut? instead;

  /// Offered for problems that can go away, also outside the app.
  final VoidCallback? onRetry;

  /// Set when trying again is not the same again, such as new words.
  final String? retryLabel;

  @override
  Widget build(BuildContext context) {
    final l = context.l, e = AiException.from(error);
    // Everything a provider does wrong comes as an AiException.
    final own = error is! AiException;
    final setup = needsAiSettings(e);
    final passing =
        retryLabel != null ||
        e.kind != AiErrorKind.refused &&
            e.kind != AiErrorKind.tooLarge &&
            e.kind != AiErrorKind.notFood;
    final again = passing && onRetry != null
        ? (
            icon: AppIcons.repeat,
            label: retryLabel ?? l.tryAgain,
            onTap: onRetry!,
          )
        : null;
    // After silence, speaking again is the best way on.
    final silent = e.kind == AiErrorKind.noSpeech;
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
      text: l.again(tries, own ? l.appFailed : l.aiError(e, provider)),
      detail: own || e.kind == AiErrorKind.network ? null : e.detail,
      steps: [
        if (setup)
          (
            icon: AppIcons.settings,
            label: l.openAiSettings,
            onTap: () async {
              await context.push('/engine');
              onSettled();
            },
          ),
        if (silent) ?again,
        ?instead,
        if (!silent) ?again,
      ],
    );
  }
}
