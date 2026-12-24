import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:goldku_app/features/scan/presentation/views/scan_view.dart';
import '../../features/dashboard/presentation/views/dashboard_view.dart';
import '../../features/portfolio/presentation/views/portfolio_view.dart';
import '../../features/buy_gold/presentation/views/buy_gold_view.dart';
import '../../features/education/presentation/views/education_view.dart';
import '../../features/account/presentation/views/account_view.dart';
import '../../features/splash/presentation/view/splash_view.dart';
import '../../features/onboarding/presentation/view/onboarding_view.dart';
import '../../features/auth/presentation/views/login_view.dart';
import '../../features/auth/presentation/views/register_view.dart';
import '../../features/auth/presentation/views/otp_view.dart';
import '../../features/portfolio/presentation/views/transaction_history_view.dart';
import '../../features/auth/presentation/views/email_verification_view.dart';
import '../../features/auth/presentation/views/face_verification_view.dart';
import '../../features/auth/presentation/viewmodels/auth_viewmodel.dart';
import '../../features/auth/domain/entities/user_entity.dart';
import '../../features/wallet/presentation/views/payment_method_view.dart';
import '../../features/wallet/presentation/views/bank_accounts_view.dart';
import '../../features/wallet/presentation/views/top_up_view.dart';
import '../../features/wallet/presentation/views/withdraw_view.dart';
import '../../features/wallet/presentation/views/transfer_view.dart';
import '../../features/wallet/data/models/payment_method.dart';
import 'main_scaffold.dart';
import '../../features/account/presentation/views/edit_profile_view.dart';
import '../../features/account/presentation/views/security_view.dart';
import '../../features/account/presentation/views/notifications_view.dart';
import '../../features/account/presentation/views/notification_inbox_view.dart';
import '../../features/account/presentation/views/help_center_view.dart';
import '../../features/account/presentation/views/about_us_view.dart';
import '../../features/account/presentation/views/card_settings_view.dart';

import '../../features/education/presentation/views/education_detail_view.dart';
import '../../features/education/domain/entities/education_article.dart';
import '../../features/portfolio/presentation/views/goal_detail_view.dart';
import '../../features/portfolio/presentation/views/add_goal_view.dart';
import '../../features/portfolio/presentation/views/edit_goal_view.dart';
import '../../features/dashboard/domain/entities/gold_investment.dart';
import '../../features/buy_gold/presentation/views/gold_confirmation_view.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final authStateNotifier = ValueNotifier<AsyncValue<UserEntity?>>(
    const AsyncValue.loading(),
  );

  ref.listen(authViewModelProvider, (_, next) {
    authStateNotifier.value = next;
  }, fireImmediately: true);

  return GoRouter(
    refreshListenable: authStateNotifier,
    initialLocation: '/splash',
    observers: [
      FirebaseAnalyticsObserver(analytics: FirebaseAnalytics.instance),
    ],
    redirect: (context, state) {
      final authState = ref.read(authViewModelProvider);
      final user = authState.asData?.value;
      final isLoggedIn = user != null;

      final isPublicRoute =
          state.uri.path == '/splash' ||
          state.uri.path == '/login' ||
          state.uri.path == '/register' ||
          state.uri.path == '/otp' ||
          state.uri.path == '/onboarding';

      if (authState.isLoading || authState.hasError) {
        return null;
      }

      if (isLoggedIn) {
        final needsEmailVerification =
            user.email != null &&
            user.email!.isNotEmpty &&
            !user.isEmailVerified;

        final needsFaceVerification = !user.isFaceVerified;

        if (needsEmailVerification) {
          if (state.uri.path != '/email-verification' &&
              state.uri.path != '/splash') {
            return '/email-verification';
          }
          return null;
        }

        if (needsFaceVerification) {
          if (state.uri.path != '/face-verification' &&
              state.uri.path != '/email-verification' &&
              state.uri.path != '/splash') {
            return '/face-verification';
          }
          return null;
        }

        // Fully Verified: Redirect away from auth/verification routes
        if (isPublicRoute ||
            state.uri.path == '/email-verification' ||
            state.uri.path == '/face-verification') {
          if (state.uri.path != '/splash' && state.uri.path != '/otp') {
            return '/';
          }
        }
      } else {
        // Not logged in
        if (!isPublicRoute) {
          return '/login';
        }
      }

      return null;
    },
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
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginView(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterView(),
      ),
      GoRoute(
        path: '/otp',
        name: 'otp',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return OtpView(extra: extra);
        },
      ),
      GoRoute(
        path: '/email-verification',
        name: 'email-verification',
        builder: (context, state) => const EmailVerificationView(),
      ),
      GoRoute(
        path: '/face-verification',
        name: 'face-verification',
        builder: (context, state) => const FaceVerificationView(),
      ),
      GoRoute(
        path: '/scan',
        name: 'scan',
        builder: (context, state) => const ScanView(),
      ),
      GoRoute(
        path: '/buy-gold',
        name: 'buy-gold',
        builder: (context, state) => const BuyGoldView(),
        routes: [
          GoRoute(
            path: 'confirm',
            name: 'gold-confirm',
            builder: (context, state) => const GoldConfirmationView(),
          ),
        ],
      ),
      GoRoute(
        path: '/portfolio/add-goal',
        name: 'add-goal',
        builder: (context, state) => const AddGoalView(),
      ),
      GoRoute(
        path: '/portfolio/goal-detail',
        name: 'goal-detail',
        builder: (context, state) {
          final goal = state.extra as GoldGoal;
          return GoalDetailView(goal: goal);
        },
      ),
      GoRoute(
        path: '/portfolio/edit-goal',
        name: 'edit-goal',
        builder: (context, state) {
          final goal = state.extra as GoldGoal;
          return EditGoalView(goal: goal);
        },
      ),
      GoRoute(
        path: '/transaction-history',
        name: 'transaction-history',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const TransactionHistoryView(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      ),
      GoRoute(
        path: '/edit-profile',
        name: 'edit-profile',
        builder: (context, state) => const EditProfileView(),
      ),
      GoRoute(
        path: '/security',
        name: 'security',
        builder: (context, state) => const SecurityView(),
      ),
      GoRoute(
        path: '/notification-settings',
        name: 'notification-settings',
        builder: (context, state) => const NotificationsView(),
      ),
      GoRoute(
        path: '/notifications',
        name: 'notifications',
        builder: (context, state) => const NotificationInboxView(),
      ),
      GoRoute(
        path: '/help-center',
        name: 'help-center',
        builder: (context, state) => const HelpCenterView(),
      ),
      GoRoute(
        path: '/about-us',
        name: 'about-us',
        builder: (context, state) => const AboutUsView(),
      ),
      GoRoute(
        path: '/card-settings',
        name: 'card-settings',
        builder: (context, state) => const CardSettingsView(),
      ),
      GoRoute(
        path: '/wallet/top-up',
        name: 'wallet-top-up',
        builder: (context, state) => const TopUpView(),
      ),
      GoRoute(
        path: '/wallet/payment-method',
        name: 'wallet-payment-method',
        builder: (context, state) {
          final allowedTypes = state.extra as List<PaymentType>?;
          return PaymentMethodView(allowedTypes: allowedTypes);
        },
      ),
      GoRoute(
        path: '/wallet/bank-accounts',
        name: 'wallet-bank-accounts',
        builder: (context, state) => const BankAccountsView(),
      ),
      GoRoute(
        path: '/wallet/withdraw',
        name: 'wallet-withdraw',
        builder: (context, state) => const WithdrawView(),
      ),
      GoRoute(
        path: '/wallet/transfer',
        name: 'wallet-transfer',
        builder: (context, state) {
          final destinationId = state.extra as String?;
          return TransferView(destinationId: destinationId);
        },
      ),
      GoRoute(
        path: '/education/detail',
        name: 'education-detail',
        builder: (context, state) {
          final article = state.extra as EducationArticle;
          return EducationDetailView(article: article);
        },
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
});
