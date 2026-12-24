import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:animate_do/animate_do.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../auth/presentation/viewmodels/auth_viewmodel.dart';
import '../../../../core/components/app_toast.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../viewmodels/dashboard_viewmodel.dart';
import '../widgets/dashboard_content.dart';
import '../widgets/dashboard_greeting.dart';
import '../widgets/dashboard_notification_badge.dart';
import '../widgets/dashboard_error_view.dart';

class DashboardView extends ConsumerWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final dashboardAsync = ref.watch(dashboardViewModelProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Reactive error handling
    ref.listen(dashboardViewModelProvider, (previous, next) {
      if (next.hasError && !next.isLoading) {
        AppToast.show(context, l10n.errorTitle, isError: true);
      }
    });

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      appBar: AppCustomBar(
        isDark: isDark,
        leading: FadeInDown(
          child: DashboardGreeting(
            userName:
                ref.watch(authViewModelProvider).asData?.value?.name ?? 'User',
          ),
        ),
        actions: [FadeInDown(child: const DashboardNotificationBadge())],
      ),
      body: dashboardAsync.when(
        data: (state) => DashboardContent(investmentData: state.investment),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => DashboardErrorView(
          onRetry: () => ref.invalidate(dashboardViewModelProvider),
        ),
      ),
    );
  }
}
