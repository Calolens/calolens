import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/surfaces.dart';
import '../../widgets/thali.dart';

/// First start: what the app does with data, and who analyses meals.
class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    Future<void> done(String? next) async {
      await ref
          .read(settingsProvider.notifier)
          .change((s) => s.copyWith(onboarded: true));
      if (!context.mounted) return;
      context.go('/');
      if (next != null) await context.push(next);
    }

    return Scaffold(
      body: Stack(
        children: [
          const Sky(),
          SafeArea(
            child: PageBody(
              top: 16,
              children: [
                ExcludeSemantics(
                  child: IgnorePointer(
                    child: Appear(
                      child: Center(
                        child: SizedBox(
                          width: 228,
                          child: Thali(
                            kcalBySlot: const {
                              MealSlot.breakfast: 0,
                              MealSlot.lunch: 0,
                            },
                            showNumbers: false,
                            progress: 0.4,
                            onTapSlot: (_) {},
                            center: FittedBox(
                              child: Text(
                                'CaloLens',
                                textScaler: TextScaler.noScaling,
                                style: context.text.titleLarge,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Appear(
                  index: 1,
                  child: Column(
                    spacing: 12,
                    children: [
                      Semantics(
                        header: true,
                        child: Text(
                          l.welcomeTitle,
                          textAlign: TextAlign.center,
                          style: context.text.displaySmall,
                        ),
                      ),
                      Text(
                        l.welcomeBody,
                        textAlign: TextAlign.center,
                        style: context.text.bodyLarge?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Appear(
                  index: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: 10,
                    children: [
                      FilledButton(
                        onPressed: () => done('/ai/sarvam'),
                        child: Text(l.useSarvam),
                      ),
                      OutlinedButton(
                        onPressed: () => done('/ai'),
                        child: Text(l.chooseOther),
                      ),
                      TextButton(
                        onPressed: () => done(null),
                        child: Text(l.continueOffline),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  l.notMedical,
                  textAlign: TextAlign.center,
                  style: context.text.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
