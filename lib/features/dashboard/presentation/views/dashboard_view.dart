import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/gold_investment.dart';
import '../viewmodels/dashboard_viewmodel.dart';
import '../widgets/dashboard_portfolio_card.dart';
import '../widgets/dashboard_avg_price_card.dart';
import '../widgets/dashboard_activity_item.dart';
import '../widgets/dashboard_interactive_chart.dart';
import '../widgets/dashboard_bottom_buttons.dart';

class DashboardView extends ConsumerStatefulWidget {
  const DashboardView({super.key});

  @override
  ConsumerState<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends ConsumerState<DashboardView>
    with SingleTickerProviderStateMixin {
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _shakeAnimation = Tween<double>(
      begin: 0,
      end: 0.1,
    ).chain(CurveTween(curve: Curves.elasticIn)).animate(_shakeController);

    // Simulate notification vibration every few seconds
    _startShakeTimer();
  }

  void _startShakeTimer() {
    Timer.periodic(const Duration(seconds: 5), (timer) {
      if (mounted) {
        _shakeController.forward(from: 0);
      }
    });
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final dashboardAsync = ref.watch(dashboardViewModelProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: Stack(
        children: [
          Positioned(
            top: 350.h,
            left: 0,
            right: 0,
            child: Image.asset(
              AppAssets.cardBackgroundTengah,
              fit: BoxFit.contain,
              opacity: const AlwaysStoppedAnimation(0.6),
            ),
          ),

          dashboardAsync.maybeWhen(
            data: (data) => _buildBody(context, data, l10n),
            error: (err, stack) => Center(child: Text('Error: $err')),
            orElse: () => const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    GoldInvestment data,
    AppLocalizations l10n,
  ) {
    return CustomScrollView(
      slivers: [
        _buildSliverAppBar(l10n),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DashboardPortfolioCard(data: data, l10n: l10n),
                SizedBox(height: 12.h),
                DashboardAvgPriceCard(data: data, l10n: l10n),
                SizedBox(height: 24.h),
                Text(
                  l10n.portfolioPerformance,
                  style: AppTextStyles.heading3.copyWith(
                    color: Colors.black87,
                    fontSize: 16.sp,
                  ),
                ),
                SizedBox(height: 16.h),
                _buildChartFilterSection(l10n),
                SizedBox(height: 16.h),
                DashboardInteractiveChart(data: data),
                SizedBox(height: 24.h),
                _buildRecentActivityHeader(l10n),
                SizedBox(height: 12.h),
                ...data.activities.map(
                  (activity) => DashboardActivityItem(activity: activity),
                ),
                SizedBox(height: 24.h),
                DashboardBottomButtons(l10n: l10n, onSell: () {}, onBuy: () {}),
                SizedBox(height: 100.h),
              ],
            ),
          ),
        ),
      ],
    );
  }

  SliverAppBar _buildSliverAppBar(AppLocalizations l10n) {
    return SliverAppBar(
      pinned: true,
      floating: false,
      backgroundColor: const Color(0xFFF8F9FA).withValues(alpha: 0.9),
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      expandedHeight: 100.h,
      flexibleSpace: FlexibleSpaceBar(
        background: Image.asset(
          AppAssets.cardBackgroundAtas,
          fit: BoxFit.cover,
        ),
      ),
      toolbarHeight: 65.h,
      titleSpacing: 20.w,
      title: Row(
        children: [
          // Profile Avatar
          Container(
            padding: EdgeInsets.all(2.w),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
            child: CircleAvatar(
              radius: 20.r,
              backgroundColor: const Color(0xFFFFE0B2),
              child: Icon(
                Icons.person,
                color: const Color(0xFFFBBC05),
                size: 24.sp,
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.greeting,
                style: AppTextStyles.bodySmall.copyWith(
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                l10n.welcomeUser,
                style: AppTextStyles.heading3.copyWith(
                  color: Colors.black87,
                  fontSize: 16.sp,
                ),
              ),
            ],
          ),
          const Spacer(),
          AnimatedBuilder(
            animation: _shakeAnimation,
            builder: (context, child) {
              return Transform.rotate(
                angle: _shakeAnimation.value,
                child: child,
              );
            },
            child: Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  const HugeIcon(
                    icon: HugeIcons.strokeRoundedNotification01,
                    color: Colors.black,
                  ),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 8.w,
                      height: 8.w,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChartFilterSection(AppLocalizations l10n) {
    return Row(
      children: [
        _buildFilterChip(l10n.filter1M, isActive: true),
        _buildFilterChip(l10n.filter6M),
        _buildFilterChip(l10n.filter1Y),
        _buildFilterChip(l10n.filterAll),
      ],
    );
  }

  Widget _buildFilterChip(String label, {bool isActive = false}) {
    return Container(
      margin: EdgeInsets.only(right: 12.w),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFFBBC05) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isActive ? Colors.transparent : Colors.grey[300]!,
        ),
      ),
      child: Text(
        label,
        style: AppTextStyles.bodySmall.copyWith(
          color: isActive ? Colors.white : Colors.grey[600],
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildRecentActivityHeader(AppLocalizations l10n) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          l10n.recentActivity,
          style: AppTextStyles.heading3.copyWith(
            color: Colors.black87,
            fontSize: 16.sp,
          ),
        ),
        Text(
          l10n.viewAll,
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w600,
            color: const Color(0xFFB8860B),
          ),
        ),
      ],
    );
  }
}
