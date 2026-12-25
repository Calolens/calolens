import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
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
      body: SafeArea(
        child: PageBody(
          children: [
            const SizedBox(height: 16),
            ExcludeSemantics(
              child: IgnorePointer(
                child: Center(
                  child: SizedBox(
                    width: 240,
                    child: Thali(
                      kcalBySlot: const {
                        MealSlot.breakfast: 0,
                        MealSlot.lunch: 0,
                      },
                      showNumbers: false,
                      progress: 0.4,
                      onTapSlot: (_) {},
                      center: Text(
                        'CaloLens',
                        textAlign: TextAlign.center,
                        style: context.text.titleMedium,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(l.welcomeTitle, style: context.text.headlineMedium),
            const SizedBox(height: 12),
            Text(l.welcomeBody, style: context.text.bodyLarge),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => done('/ai/sarvam'),
              child: Text(l.useSarvam),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () => done('/ai'),
              child: Text(l.chooseOther),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => done(null),
              child: Text(l.continueOffline),
            ),
            const SizedBox(height: 16),
            Text(l.notMedical, style: context.text.bodySmall),
          ],
        ),
      ),
    );
  }
}
