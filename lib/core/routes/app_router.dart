import 'package:fixmate_ai/core/enums/problem_category.dart';
import 'package:fixmate_ai/core/routes/app_routes.dart';
import 'package:fixmate_ai/core/service/app_prefs.dart';
import 'package:fixmate_ai/features/auth/screens/forgot_password_screen.dart';
import 'package:fixmate_ai/features/auth/screens/login_screen.dart';
import 'package:fixmate_ai/features/auth/screens/signup_screen.dart';
import 'package:fixmate_ai/features/auth/service/auth_service.dart';
import 'package:fixmate_ai/features/cart/screen/cart_screen.dart';
import 'package:fixmate_ai/features/details/screen/product_details_screen.dart';
import 'package:fixmate_ai/features/home/screen/home_screen.dart';
import 'package:fixmate_ai/features/marketplace/screen/marketplace_screen.dart';
import 'package:fixmate_ai/features/my_repairs/screen/my_repairs_screen.dart';
import 'package:fixmate_ai/features/nav/screen/nav_shell.dart';
import 'package:fixmate_ai/features/onboard/screen/onboard_screen.dart';
import 'package:fixmate_ai/features/problem_scan/screen/describe_problem_screen.dart';
import 'package:fixmate_ai/features/problem_scan/screen/diagnosis_result_screen.dart';
import 'package:fixmate_ai/features/problem_scan/screen/repair_manual_screen.dart';
import 'package:fixmate_ai/features/problem_scan/screen/scan_problem_screen.dart';
import 'package:fixmate_ai/features/recent/screen/recent_screen.dart';
import 'package:fixmate_ai/features/settting/screen/settings_screen.dart';
import 'package:fixmate_ai/features/splash/splash_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final prefs = ref.watch(appPrefsProvider);
  final auth = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: RoutePath.splash,
    redirect: (context, state) {
      final path = state.matchedLocation;
      if (!prefs.hasSeenOnboarding) {
        return path == RoutePath.onboarding ? null : RoutePath.onboarding;
      }
      if (auth.isLoading) {
        return path == RoutePath.splash ? null : RoutePath.splash;
      }
      final loggedIn = auth.value != null;
      final isAuth = path == RoutePath.login || path == RoutePath.signup;
      final isEntry = path == RoutePath.splash || path == RoutePath.onboarding;

      if (isEntry || (loggedIn && isAuth)) {
        return loggedIn ? RoutePath.home : RoutePath.signup;
      }
      if (!loggedIn && !isAuth) return RoutePath.signup;
      return null;
    },
    routes: [
      GoRoute(
        path: RoutePath.login,
        name: RouteNames.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RoutePath.signup,
        name: RouteNames.signup,
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: RoutePath.forgotPassword,
        name: RouteNames.forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: RoutePath.splash,
        name: RoutePath.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RoutePath.onboarding,
        name: RouteNames.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: RoutePath.productDetails,
        name: RouteNames.productDetails,
        builder: (context, state) =>
            ProductDetailsScreen(id: state.pathParameters['id']!),
      ),
      GoRoute(
        path: RoutePath.cart,
        name: RouteNames.cart,
        builder: (context, state) => const CartScreen(),
      ),
      GoRoute(
        path: RoutePath.scanProblem,
        name: RouteNames.scanProblem,
        builder: (context, state) {
          final category =
              state.extra as ProblemCategory? ?? ProblemCategory.general;

          return ScanProblemScreen(category: category);
        },
      ),
      GoRoute(
        path: RoutePath.describeProblem,
        name: RouteNames.describeProblem,
        builder: (context, state) =>
            DescribeProblemScreen(category: state.extra! as ProblemCategory),
      ),
      GoRoute(
        path: RoutePath.diagnosisResult,
        name: RouteNames.diagnosisResult,
        builder: (context, state) => const DiagnosisResultScreen(),
      ),
      GoRoute(
        path: RoutePath.myRepairs,
        name: RouteNames.myRepairs,
        builder: (context, state) => const MyRepairsScreen(),
      ),
      GoRoute(
        path: RoutePath.repairManual,
        name: RouteNames.repairManual,
        pageBuilder: (context, state) {
          return MaterialPage<void>(
            fullscreenDialog: true,
            child: RepairManualScreen(markdown: state.extra as String? ?? ''),
          );
        },
      ),

      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return NavShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePath.home,
                name: RouteNames.home,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePath.marketplace,
                name: RouteNames.marketplace,
                builder: (context, state) => const MarketplaceScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePath.recent,
                name: RouteNames.recent,
                builder: (context, state) => const RecentScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePath.setting,
                name: RouteNames.setting,
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
  );
});
