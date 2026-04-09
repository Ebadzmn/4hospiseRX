import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/splash/splash_page.dart';
import '../features/splash/splash_binding.dart';
import '../features/onboarding/onboarding_page.dart';
import '../features/auth/login/login_page.dart';
import '../features/auth/signup/signup_page.dart';
import '../features/auth/forgot_password/forgot_password_page.dart';
import '../features/home/home_page.dart';
import '../features/home/home_binding.dart';
import '../features/tools/tools_page.dart';
import '../features/solutions/solutions_page.dart';
import '../features/profile/profile_page.dart';
import '../core/widgets/custom_bottom_nav.dart' as custom_nav;
import 'app_routes.dart';

class AppPages {
  static final router = GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) {
          SplashBinding().dependencies();
          return const SplashPage();
        },
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: AppRoutes.signup,
        builder: (context, state) => const SignupPage(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return Scaffold(
            body: child,
            bottomNavigationBar: const custom_nav.CustomBottomNav(),
          );
        },
        routes: [
          GoRoute(
            path: AppRoutes.home,
            builder: (context, state) {
              HomeBinding().dependencies();
              return const HomePage();
            },
          ),
          GoRoute(
            path: AppRoutes.tools,
            builder: (context, state) => const ToolsPage(),
          ),
          GoRoute(
            path: AppRoutes.solutions,
            builder: (context, state) => const SolutionsPage(),
          ),
          GoRoute(
            path: AppRoutes.profile,
            builder: (context, state) => const ProfilePage(),
          ),
        ],
      ),
    ],
  );
}
