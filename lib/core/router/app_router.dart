import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/dashboard/presentation/views/dashboard_view.dart';
import '../../features/portfolio/presentation/views/portfolio_view.dart';
import '../../features/buy_gold/presentation/views/buy_gold_view.dart';
import '../../features/education/presentation/views/education_view.dart';
import '../../features/account/presentation/views/account_view.dart';
import '../../features/splash/presentation/view/splash_view.dart';
import '../../features/onboarding/presentation/view/onboarding_view.dart';
import 'main_scaffold.dart';

class AppRouter {
  static final GoRouter config = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashView(),
      ),
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => const OnboardingView(),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return MainScaffold(currentPath: state.uri.path, child: child);
        },
        routes: [
          GoRoute(
            path: '/',
            name: 'home',
            pageBuilder: (context, state) =>
                NoTransitionPage(child: const DashboardView()),
          ),
          GoRoute(
            path: '/portfolio',
            name: 'portfolio',
            pageBuilder: (context, state) =>
                NoTransitionPage(child: const PortfolioView()),
          ),
          GoRoute(
            path: '/buy-gold',
            name: 'buy-gold',
            pageBuilder: (context, state) =>
                NoTransitionPage(child: const BuyGoldView()),
          ),
          GoRoute(
            path: '/education',
            name: 'education',
            pageBuilder: (context, state) =>
                NoTransitionPage(child: const EducationView()),
          ),
          GoRoute(
            path: '/account',
            name: 'account',
            pageBuilder: (context, state) =>
                NoTransitionPage(child: const AccountView()),
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Page not found: ${state.error}'))),
  );
}
