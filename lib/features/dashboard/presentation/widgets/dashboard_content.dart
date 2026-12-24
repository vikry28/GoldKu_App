import 'package:animate_do/animate_do.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../account/presentation/viewmodels/account_view_model.dart';
import '../../domain/entities/gold_investment.dart';
import '../viewmodels/dashboard_viewmodel.dart';

import 'dashboard_activity_item.dart';
import 'dashboard_interactive_chart.dart';
import 'wallet_dashboard_section.dart';
import 'dashboard_card_slider.dart';
import 'dashboard_price_section.dart';
import 'dashboard_action_buttons.dart';
import 'dashboard_recent_activity_header.dart';
import 'dashboard_empty_activity.dart';

class DashboardContent extends ConsumerWidget {
  final GoldInvestment investmentData;

  const DashboardContent({super.key, required this.investmentData});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currencyCode = ref.watch(accountViewModelProvider).currency;

    return RefreshIndicator(
      onRefresh: () async =>
          ref.read(dashboardViewModelProvider.notifier).refresh(),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 24.h),
            FadeInDown(
              duration: const Duration(milliseconds: 500),
              child: const WalletDashboardSection(),
            ),
            SizedBox(height: 24.h),
            FadeInDown(
              duration: const Duration(milliseconds: 600),
              child: DashboardCardSlider(
                investmentData: investmentData,
                currencyCode: currencyCode,
              ),
            ),
            SizedBox(height: 24.h),
            DashboardPriceSection(data: investmentData),
            SizedBox(height: 20.h),
            FadeInUp(
              duration: const Duration(milliseconds: 600),
              child: DashboardInteractiveChart(data: investmentData),
            ),
            SizedBox(height: 32.h),
            const DashboardActionButtons(),
            SizedBox(height: 40.h),
            const DashboardRecentActivityHeader(),
            SizedBox(height: 16.h),
            if (investmentData.activities.isEmpty)
              const DashboardEmptyActivity()
            else
              ...investmentData.activities
                  .take(3)
                  .map(
                    (activity) => DashboardActivityItem(
                      activity: activity,
                      currencyCode: currencyCode,
                    ),
                  ),
            SizedBox(height: 120.h),
          ],
        ),
      ),
    );
  }
}
