import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../domain/entities/gold_investment.dart';
import 'dashboard_portfolio_card.dart';
import 'dashboard_wallet_card.dart';

class DashboardCardSlider extends ConsumerStatefulWidget {
  final GoldInvestment investmentData;
  final String currencyCode;

  const DashboardCardSlider({
    super.key,
    required this.investmentData,
    required this.currencyCode,
  });

  @override
  ConsumerState<DashboardCardSlider> createState() =>
      _DashboardCardSliderState();
}

class _DashboardCardSliderState extends ConsumerState<DashboardCardSlider> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 240.h,
          child: PageView(
            controller: _pageController,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: const DashboardWalletCard(),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: DashboardPortfolioCard(
                  data: widget.investmentData,
                  currencyCode: widget.currencyCode,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12.h),
        Center(
          child: SmoothPageIndicator(
            controller: _pageController,
            count: 2,
            effect: ExpandingDotsEffect(
              dotHeight: 6.h,
              dotWidth: 6.w,
              activeDotColor: const Color(0xFFC5A352),
              dotColor: Colors.grey.withValues(alpha: 0.3),
              expansionFactor: 4,
              spacing: 8.w,
            ),
          ),
        ),
      ],
    );
  }
}
