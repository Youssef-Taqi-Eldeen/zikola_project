import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zikola_project/Core/routing/app_routes.dart';
import 'package:zikola_project/Features/onboarding/presentation/onboarding_view.dart';
import 'package:zikola_project/Features/splash/presentation/splash_view.dart';

class AppRouter {
  static final router = GoRouter(
    routes: [
      GoRoute(
        path: AppRoutes.kSplashView,
        builder: (context, state) => SplashView(),
      ),
      GoRoute(
        path: AppRoutes.kOnboardingView,
        builder: (context, state) => const OnboardingView(),
      ),
      GoRoute(
        path: AppRoutes.kLoginView,
        builder: (context, state) => const Scaffold(
          body: Center(child: Text("Login Page")),
        ), // صفحة مؤقتة للتجربة
      ),
    ],
  );
}
