import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../features/ai/ai_screens.dart';
import '../features/backup/backup_screen.dart';
import '../features/food/barcode.dart';
import '../features/food/custom_food_screen.dart';
import '../features/food/search_screen.dart';
import '../features/goals/goal_screen.dart';
import '../features/log/draft.dart';
import '../features/log/photo_screen.dart';
import '../features/log/review_screen.dart';
import '../features/log/saved_screen.dart';
import '../features/log/speak_screen.dart';
import '../features/settings/onboarding_screen.dart';
import '../features/settings/settings_screens.dart';
import '../features/today/today_screen.dart';
import '../features/trends/trends_screen.dart';
import 'diary.dart';
import 'state.dart';
import 'text.dart';

final routerProvider = Provider<GoRouter>((ref) {
  MealSlot slot(GoRouterState s) =>
      MealSlot.parse(s.uri.queryParameters['slot'] ?? '');
  final router = GoRouter(
    initialLocation: ref.read(settingsProvider).onboarded ? '/' : '/welcome',
    routes: [
      GoRoute(path: '/welcome', builder: (_, _) => const OnboardingScreen()),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => _Tabs(shell),
        branches: [
          for (final (path, screen) in [
            ('/', const TodayScreen()),
            ('/trends', const TrendsScreen()),
            ('/settings', const SettingsScreen()),
          ])
            StatefulShellBranch(
              routes: [GoRoute(path: path, builder: (_, _) => screen)],
            ),
        ],
      ),
      GoRoute(
        path: '/speak',
        builder: (_, s) => SpeakScreen(slot: slot(s)),
      ),
      GoRoute(
        path: '/photo',
        builder: (_, s) => PhotoScreen(slot: slot(s)),
      ),
      GoRoute(
        path: '/review',
        redirect: (_, s) => s.extra is MealDraft ? null : '/',
        builder: (_, s) => ReviewScreen(s.extra! as MealDraft),
      ),
      GoRoute(
        path: '/saved/:id',
        builder: (_, s) => SavedScreen(s.pathParameters['id']!),
      ),
      GoRoute(
        path: '/meal/:id',
        builder: (_, s) => EditMealScreen(s.pathParameters['id']!),
      ),
      GoRoute(
        path: '/search',
        builder: (_, s) => SearchScreen(
          query: s.uri.queryParameters['q'] ?? '',
          foodOnly: s.uri.queryParameters['food'] == '1',
        ),
      ),
      GoRoute(path: '/barcode', builder: (_, _) => const BarcodeScreen()),
      GoRoute(
        path: '/food/new',
        builder: (_, s) => CustomFoodScreen(
          seed: s.extra is FoodSeed
              ? s.extra! as FoodSeed
              : FoodSeed(name: s.uri.queryParameters['name']),
        ),
      ),
      GoRoute(
        path: '/food/:id',
        builder: (_, s) => _EditFood(s.pathParameters['id']!),
      ),
      GoRoute(path: '/goal', builder: (_, _) => const GoalScreen()),
      GoRoute(path: '/ai', builder: (_, _) => const AiProvidersScreen()),
      GoRoute(
        path: '/ai/:vendor',
        redirect: (_, s) =>
            AiVendor.parse(s.pathParameters['vendor']) == null ? '/ai' : null,
        builder: (_, s) =>
            AiProviderScreen(AiVendor.parse(s.pathParameters['vendor'])!),
      ),
      GoRoute(path: '/privacy', builder: (_, _) => const PrivacyScreen()),
      GoRoute(path: '/backup', builder: (_, _) => const BackupScreen()),
      GoRoute(path: '/sources', builder: (_, _) => const SourcesScreen()),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

class _Tabs extends StatelessWidget {
  const _Tabs(this.shell);

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: (i) =>
            shell.goBranch(i, initialLocation: i == shell.currentIndex),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.today_outlined),
            selectedIcon: const Icon(Icons.today),
            label: l.diary,
          ),
          NavigationDestination(
            icon: const Icon(Icons.bar_chart_outlined),
            selectedIcon: const Icon(Icons.bar_chart),
            label: l.trends,
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings),
            label: l.settings,
          ),
        ],
      ),
    );
  }
}

class _EditFood extends ConsumerWidget {
  const _EditFood(this.id);

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) => FutureBuilder(
    future: ref.read(foodsProvider).byId(id),
    builder: (_, f) => f.data == null
        ? const Scaffold(body: Center(child: CircularProgressIndicator()))
        : CustomFoodScreen(food: f.data),
  );
}
