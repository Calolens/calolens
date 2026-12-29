import 'package:ai_core/ai_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart' show Food;
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../features/ai/ai_screens.dart';
import '../features/backup/backup_screen.dart';
import '../features/database/database_screen.dart';
import '../features/database/food_list_screen.dart';
import '../features/database/food_screen.dart';
import '../features/engine/engine_screen.dart';
import '../features/engine/how_screen.dart';
import '../features/engine/model_screen.dart';
import '../features/food/custom_food_screen.dart';
import '../features/food/picture_choice.dart';
import '../features/food/search_screen.dart';
import '../features/goals/goal_screen.dart';
import '../features/guides/guide.dart';
import '../features/guides/guides_screen.dart';
import '../features/log/draft.dart';
import '../features/log/log_actions.dart';
import '../features/log/photo_screen.dart';
import '../features/log/quick_add.dart';
import '../features/log/review_screen.dart';
import '../features/log/saved_screen.dart';
import '../features/log/speak_screen.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/photos/photos_screen.dart';
import '../features/pictures/credits_screen.dart';
import '../features/reminders/notifications_screen.dart';
import '../features/scan/scan_screen.dart';
import '../features/settings/language_screen.dart';
import '../features/settings/settings_screens.dart';
import '../features/today/today_screen.dart';
import '../features/trends/trends_screen.dart';
import '../features/workout/exercises_screen.dart';
import '../features/workout/plan_screen.dart';
import '../features/workout/workout_screen.dart';
import '../features/workout/workouts_screen.dart';
import '../widgets/common.dart';
import '../widgets/nav_bar.dart';
import 'diary.dart';
import 'icons.dart';
import 'motion.dart';
import 'state.dart';
import 'text.dart';

final routerProvider = Provider<GoRouter>((ref) {
  MealSlot slot(GoRouterState s) =>
      MealSlot.parse(s.uri.queryParameters['slot'] ?? '');
  final tabs = <(String, Widget, GlobalKey)>[
    ('/', const TodayScreen(), GlobalKey()),
    ('/trends', const TrendsScreen(), GlobalKey()),
    ('/settings', const SettingsScreen(), GlobalKey()),
  ];
  final router = GoRouter(
    observers: [PageMessages()],
    // Another app can start this one with a page in its call. It gets the first
    // page, and never the microphone or the camera.
    overridePlatformDefaultLocation: true,
    initialLocation: ref.read(settingsProvider).onboarded ? '/' : '/welcome',
    routes: [
      GoRoute(path: '/welcome', builder: (_, _) => const OnboardingScreen()),
      GoRoute(
        path: '/again',
        builder: (_, _) => const OnboardingScreen(again: true),
      ),
      StatefulShellRoute(
        builder: (_, _, shell) => _Tabs(shell, [for (final t in tabs) t.$3]),
        navigatorContainerBuilder: (_, shell, children) =>
            FadeTabs(index: shell.currentIndex, children: children),
        branches: [
          for (final (path, screen, key) in tabs)
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: path,
                  builder: (_, _) => KeyedSubtree(key: key, child: screen),
                ),
              ],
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
          logs: s.uri.queryParameters['logs'] == '1',
          slot: slot(s),
        ),
      ),
      GoRoute(
        path: '/scan',
        builder: (_, s) => ScanScreen(
          slot: slot(s),
          fill: s.uri.queryParameters['fill'] == '1',
        ),
      ),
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
        builder: (_, s) => FoodScreen(s.pathParameters['id']!),
      ),
      GoRoute(
        path: '/food/:id/edit',
        builder: (_, s) => _EditFood(
          s.pathParameters['id']!,
          seed: s.extra is FoodSeed ? s.extra! as FoodSeed : null,
        ),
      ),
      GoRoute(
        path: '/pictures',
        builder: (_, _) => const PicturePickerScreen(),
      ),
      GoRoute(path: '/database', builder: (_, _) => const DatabaseScreen()),
      GoRoute(
        path: '/database/foods',
        builder: (_, _) => const FoodListScreen(),
      ),
      GoRoute(path: '/photos', builder: (_, _) => const PhotosScreen()),
      GoRoute(
        path: '/photos/:id',
        builder: (_, s) => PhotoScreenOf(s.pathParameters['id']!),
      ),
      GoRoute(path: '/workouts', builder: (_, _) => const WorkoutsScreen()),
      GoRoute(
        path: '/workout/:id',
        builder: (_, s) => WorkoutScreen(s.pathParameters['id']!),
      ),
      GoRoute(path: '/exercises', builder: (_, _) => const ExercisesScreen()),
      GoRoute(
        path: '/plan/:id',
        builder: (_, s) => PlanScreen(s.pathParameters['id']!),
      ),
      GoRoute(path: '/guides', builder: (_, _) => const GuidesScreen()),
      GoRoute(
        path: '/guides/:id',
        redirect: (_, s) =>
            GuideId.parse(s.pathParameters['id']) == null ? '/guides' : null,
        builder: (_, s) => GuideScreen(GuideId.parse(s.pathParameters['id'])!),
      ),
      GoRoute(path: '/goal', builder: (_, _) => const GoalScreen()),
      GoRoute(path: '/language', builder: (_, _) => const LanguageScreen()),
      GoRoute(path: '/engine', builder: (_, _) => const EngineScreen()),
      GoRoute(
        path: '/engine/:job',
        redirect: (_, s) => _job(s) == null ? '/engine' : null,
        builder: (_, s) => ModelScreen(_job(s)!),
      ),
      GoRoute(path: '/how', builder: (_, _) => const HowScreen()),
      GoRoute(
        path: '/ai/:vendor',
        redirect: (_, s) => AiVendor.parse(s.pathParameters['vendor']) == null
            ? '/engine'
            : null,
        builder: (_, s) =>
            AiProviderScreen(AiVendor.parse(s.pathParameters['vendor'])!),
      ),
      GoRoute(path: '/privacy', builder: (_, _) => const PrivacyScreen()),
      GoRoute(
        path: '/notifications',
        builder: (_, _) => const NotificationsScreen(),
      ),
      GoRoute(path: '/backup', builder: (_, _) => const BackupScreen()),
      GoRoute(path: '/sources', builder: (_, _) => const SourcesScreen()),
      GoRoute(
        path: '/sources/pictures',
        builder: (_, _) => const PictureCreditsScreen(),
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

class _Tabs extends ConsumerWidget {
  const _Tabs(this.shell, this.pages);

  final StatefulNavigationShell shell;
  final List<GlobalKey> pages;

  /// A tap on the open tab goes back to its start: the top of the page, and
  /// today in the Diary.
  void _select(BuildContext context, WidgetRef ref, int i) {
    if (i != shell.currentIndex) {
      hideMessage(context);
      Feel.turn();
      return shell.goBranch(i);
    }
    if (i == 0) ref.read(selectedDayProvider.notifier).today();
    final page = pages[i].currentContext;
    final scroll = page == null ? null : PrimaryScrollController.maybeOf(page);
    for (final p in scroll?.positions ?? const <ScrollPosition>[]) {
      p.moveTo(
        0,
        duration: Motion.of(context, Motion.move),
        curve: Motion.curve,
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    void log() {
      Feel.press();
      showLogActions(context, ref);
    }

    return Scaffold(
      body: shell,
      bottomNavigationBar: NavBar(
        index: shell.currentIndex,
        onSelect: (i) => _select(context, ref, i),
        onAdd: log,
        around: (pill) => QuickAdd(onTap: log, child: pill),
        items: [
          (AppIcons.diary, l.diary),
          (AppIcons.trends, l.trends),
          (AppIcons.settings, l.settings),
        ],
      ),
    );
  }
}

final _ownFoodProvider = FutureProvider.autoDispose.family<Food?, String>(
  (ref, id) => ref.watch(foodsProvider).byId(id),
);

class _EditFood extends ConsumerWidget {
  const _EditFood(this.id, {this.seed});

  final String id;
  final FoodSeed? seed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, found = ref.watch(_ownFoodProvider(id));
    if (found.value case final food?) {
      return CustomFoodScreen(food: food, seed: seed);
    }
    if (found.isLoading) {
      return AppPage(
        title: l.editFood,
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    return AppPage(
      title: l.editFood,
      children: [
        AskBox.problem(
          l.foodGone,
          actions: [
            FilledButton(
              onPressed: () =>
                  context.canPop() ? context.pop() : context.go('/'),
              child: Text(l.goBack),
            ),
          ],
        ),
      ],
    );
  }
}

AiJob? _job(GoRouterState s) =>
    AiJob.values.where((j) => j.name == s.pathParameters['job']).firstOrNull;
