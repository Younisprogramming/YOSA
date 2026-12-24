import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/gym/presentation/gym_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/hub/presentation/hub_screen.dart';
import '../../features/meals/presentation/meal_editor_screen.dart';
import '../../features/meals/presentation/meals_screen.dart';
import '../../features/nutrition_intro/presentation/nutrition_intro_screen.dart';
import '../../features/onboarding/presentation/name_screen.dart';
import '../../features/onboarding/presentation/setup_screen.dart';
import '../../features/onboarding/presentation/welcome_screen.dart';
import '../../features/premium/presentation/alternatives_screen.dart';
import '../../features/premium/presentation/premium_screen.dart';
import '../../features/progress/presentation/history_screen.dart';
import '../../features/progress/presentation/progress_screen.dart';
import '../../features/progress/presentation/weekly_report_screen.dart';
import '../../features/rebalancing/domain/adjustment.dart';
import '../../features/rebalancing/presentation/adjustment_screen.dart';
import '../../features/rebalancing/presentation/tutorial_screen.dart';
import '../../features/splash/presentation/splash_screen.dart';
import 'app_shell.dart';

GoRoute _route(String path, GoRouterWidgetBuilder builder) =>
    GoRoute(path: path, builder: builder);

final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: '/splash',
    routes: [
      _route('/splash', (_, _) => const SplashScreen()),
      _route('/welcome', (_, _) => const WelcomeScreen()),
      _route('/name', (_, _) => const NameScreen()),
      _route('/setup', (_, _) => const SetupScreen()),
      _route('/profile', (_, _) => const SetupScreen(editing: true)),
      _route('/hub', (_, _) => const HubScreen()),
      // Phase 2 plugs the gym module in here.
      _route('/gym', (_, _) => const GymScreen()),
      _route('/nutrition-intro', (_, _) => const NutritionIntroScreen()),
      _route('/tutorial', (_, _) => const TutorialScreen()),
      _route(
        '/meals/:slot',
        (_, state) =>
            MealEditorScreen(slot: int.parse(state.pathParameters['slot']!)),
      ),
      GoRoute(
        path: '/adjustment',
        redirect: (_, state) => state.extra is Adjustment ? null : '/home',
        builder: (_, state) =>
            AdjustmentScreen(proposal: state.extra! as Adjustment),
      ),
      _route(
        '/premium/:feature',
        (_, state) => PremiumScreen(feature: state.pathParameters['feature']!),
      ),
      _route(
        '/alternatives/:meal',
        (_, state) => AlternativesScreen(
          mealId: int.parse(state.pathParameters['meal']!),
        ),
      ),
      _route('/weekly', (_, _) => const WeeklyReportScreen()),
      _route('/history', (_, _) => const AdjustmentHistoryScreen()),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [_route('/home', (_, _) => const HomeScreen())],
          ),
          StatefulShellBranch(
            routes: [_route('/meals', (_, _) => const MealsScreen())],
          ),
          StatefulShellBranch(
            routes: [_route('/progress', (_, _) => const ProgressScreen())],
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
