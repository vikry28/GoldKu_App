import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/localization/l10n/app_localizations.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../features/dashboard/domain/entities/gold_investment.dart';

class TransactionSuccessSheet extends StatelessWidget {
  final GoldActivity transaction;
  final String currencyCode;
  final VoidCallback? onViewDetail;
  final VoidCallback? onBackToHome;

  const TransactionSuccessSheet({
    super.key,
    required this.transaction,
    required this.currencyCode,
    this.onViewDetail,
    this.onBackToHome,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Container(
          width: double.infinity,
          height: double.infinity,
          color: isDark ? AppColors.backgroundDark : const Color(0xFFFFFBF0),
          child: Stack(
            children: [
              Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: Column(
                        children: [
                          SizedBox(height: 80.h),
                          // Status Icon
                          _buildStatusIcon(transaction.status),
                          SizedBox(height: 32.h),

                          // Title
                          Text(
                            _getStatusTitle(
                              transaction.status,
                              transaction.type,
                              l10n,
                            ),
                            style: TextStyle(
                              fontSize: 28.sp,
                              fontWeight: FontWeight.w900,
                              color: isDark ? Colors.white : Colors.black,
                              letterSpacing: -0.8,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 16.h),

                          // Description
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            child: Text(
                              _getStatusDescription(
                                transaction.status,
                                transaction.type,
                                l10n,
                              ),
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: isDark ? Colors.white70 : Colors.black54,
                                height: 1.6,
                                fontWeight: FontWeight.w500,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          SizedBox(height: 40.h),

                          // Transaction Summary Card (Receipt Style)
                          _buildTransactionSummary(context, locale, isDark),
                          SizedBox(height: 48.h),
                        ],
                      ),
                    ),
                  ),

                  // Action Buttons at bottom
                  Container(
                    padding: EdgeInsets.only(
                      left: 24.w,
                      right: 24.w,
                      top: 24.h,
                      bottom: (bottomPadding > 0 ? bottomPadding : 24.h),
                    ),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.surfaceDark : Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(32.r),
                        topRight: Radius.circular(32.r),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.08),
                          blurRadius: 30,
                          offset: const Offset(0, -10),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (transaction.status ==
                            GoldActivityStatus.success) ...[
                          _buildPrimaryButton(
                            context,
                            text: l10n.viewTransactionDetail,
                            onPressed: onViewDetail,
                          ),
                          SizedBox(height: 12.h),
                          _buildSecondaryButton(
                            context,
                            text: l10n.backToHome,
                            onPressed:
                                onBackToHome ??
                                () => Navigator.of(context).pop(),
                          ),
                        ] else ...[
                          _buildPrimaryButton(
                            context,
                            text: l10n.backToHome,
                            onPressed:
                                onBackToHome ??
                                () => Navigator.of(context).pop(),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              // Close Button
              Positioned(
                top: MediaQuery.of(context).padding.top + 48.h,
                right: 20.w,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      color: isDark
                          ? Colors.white12
                          : Colors.black.withValues(alpha: 0.05),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.close_rounded,
                      color: isDark ? Colors.white70 : Colors.black54,
                      size: 24.sp,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusIcon(GoldActivityStatus status) {
    Color primaryColor;
    Color secondaryColor;
    IconData icon;

    switch (status) {
      case GoldActivityStatus.success:
        primaryColor = const Color(0xFFF9C74F);
        secondaryColor = const Color(0xFFFFF4D6);
        icon = Icons.check_rounded;
        break;
      case GoldActivityStatus.pending:
        primaryColor = const Color(0xFFF9A825);
        secondaryColor = const Color(0xFFFFF9E6);
        icon = Icons.access_time_rounded;
        break;
      case GoldActivityStatus.failed:
        primaryColor = const Color(0xFFE63946);
        secondaryColor = const Color(0xFFFFE5E8);
        icon = Icons.close_rounded;
        break;
      case GoldActivityStatus.cancelled:
        primaryColor = const Color(0xFF9E9E9E);
        secondaryColor = const Color(0xFFF5F5F5);
        icon = Icons.cancel_rounded;
        break;
    }

    return Container(
      width: 100.w,
      height: 100.w,
      decoration: BoxDecoration(shape: BoxShape.circle, color: secondaryColor),
      child: Center(
        child: Icon(icon, color: primaryColor, size: 48.sp),
      ),
    );
  }

  Widget _buildTransactionSummary(
    BuildContext context,
    String locale,
    bool isDark,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final formattedDate = DateFormat(
      'dd MMM yyyy, HH:mm',
      locale,
    ).format(transaction.date);

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.background : AppColors.surface,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: isDark ? AppColors.background : AppColors.surface,
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(24.w),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    HugeIcon(
                      icon: HugeIcons.strokeRoundedGold,
                      color: const Color(0xFFC5A352),
                      size: 24.sp,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'GoldKu',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w900,
                        color: isDark ? Colors.white : Colors.black,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                Text(
                  l10n.transactionSummary,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 2,
                  ),
                ),
              ],
            ),
          ),
          _buildDashedDivider(isDark),
          Padding(
            padding: EdgeInsets.all(24.w),
            child: Column(
              children: [
                _buildReceiptRow(
                  l10n.transactionNumber,
                  transaction.formattedId,
                  isDark,
                  isMonospace: true,
                  isCopiable: true,
                ),
                SizedBox(height: 16.h),
                _buildReceiptRow(l10n.transactionDate, formattedDate, isDark),
                SizedBox(height: 16.h),
                _buildReceiptRow(
                  l10n.statusLabel,
                  _getStatusText(transaction.status, l10n),
                  isDark,
                  valueColor: _getStatusColor(transaction.status),
                ),
                SizedBox(height: 16.h),
                if (transaction.type == GoldActivityType.buy ||
                    transaction.type == GoldActivityType.sell) ...[
                  _buildReceiptRow(
                    l10n.totalGold,
                    CurrencyFormatter.toGram(
                      transaction.amountGram,
                      locale: locale,
                    ),
                    isDark,
                  ),
                  SizedBox(height: 16.h),
                  _buildReceiptRow(
                    l10n.pricePerGram,
                    CurrencyFormatter.format(
                      transaction.amountGram > 0
                          ? transaction.totalPrice / transaction.amountGram
                          : 0,
                      locale: locale,
                      currencyCode: currencyCode,
                      fromCurrency: transaction.currency,
                    ),
                    isDark,
                  ),
                  SizedBox(height: 16.h),
                ],
                _buildReceiptRow(
                  l10n.transactionType,
                  _getTransactionTypeText(transaction.type, l10n),
                  isDark,
                ),
              ],
            ),
          ),
          _buildDashedDivider(isDark),
          Padding(
            padding: EdgeInsets.all(24.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.totalPayment,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w800,
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                ),
                Text(
                  CurrencyFormatter.format(
                    transaction.totalPrice,
                    locale: locale,
                    currencyCode: currencyCode,
                    fromCurrency: transaction.currency,
                  ),
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w900,
                    color: const Color(0xFFC5A352),
                  ),
                ),
              ],
            ),
          ),
          _buildDashedDivider(isDark),

          // Barcode visual
          Padding(
            padding: EdgeInsets.all(24.w),
            child: Column(
              children: [
                Container(
                  height: 40.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.05)
                        : Colors.black.withValues(alpha: 0.03),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(30, (index) {
                      final barWidth = (index % 3 == 0) ? 2.w : 1.w;
                      final barColor = isDark ? Colors.white38 : Colors.black26;
                      return Container(
                        margin: EdgeInsets.symmetric(horizontal: 1.5.w),
                        width: barWidth,
                        height: 25.h,
                        color: index % 5 == 0 ? Colors.transparent : barColor,
                      );
                    }),
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  'GOLD-KU-APP-RECEIPT',
                  style: TextStyle(
                    fontSize: 8.sp,
                    letterSpacing: 4,
                    color: isDark ? Colors.white38 : Colors.black26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 8.h),

          // Receipt zigzag effect
          ClipPath(
            clipper: ZigZagClipper(),
            child: Container(
              height: 12.h,
              width: double.infinity,
              color: isDark
                  ? AppColors.backgroundDark
                  : const Color(0xFFFFFBF0),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReceiptRow(
    String label,
    String value,
    bool isDark, {
    Color? valueColor,
    bool isMonospace = false,
    bool isCopiable = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.sp,
              color: isDark ? Colors.white54 : Colors.black45,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          flex: 3,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Flexible(
                child: Text(
                  value,
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color:
                        valueColor ?? (isDark ? Colors.white : Colors.black87),
                    fontWeight: FontWeight.w700,
                    fontFamily: isMonospace ? 'monospace' : null,
                  ),
                ),
              ),
              if (isCopiable) ...[
                SizedBox(width: 4.w),
                GestureDetector(
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: value));
                  },
                  child: Icon(
                    Icons.copy_rounded,
                    size: 14.sp,
                    color: Colors.grey,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDashedDivider(bool isDark) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: List.generate(
          30,
          (index) => Expanded(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 2.w),
              height: 1.h,
              color: isDark
                  ? Colors.white.withValues(alpha: 0.1)
                  : Colors.black.withValues(alpha: 0.05),
            ),
          ),
        ),
      ),
    );
  }

  String _getStatusText(GoldActivityStatus status, AppLocalizations l10n) {
    switch (status) {
      case GoldActivityStatus.success:
        return l10n.success;
      case GoldActivityStatus.pending:
        return l10n.pending;
      case GoldActivityStatus.failed:
        return l10n.failed;
      case GoldActivityStatus.cancelled:
        return l10n.cancelled;
    }
  }

  Color _getStatusColor(GoldActivityStatus status) {
    switch (status) {
      case GoldActivityStatus.success:
        return const Color(0xFF2E7D32);
      case GoldActivityStatus.pending:
        return const Color(0xFFF9A825);
      case GoldActivityStatus.failed:
        return const Color(0xFFD32F2F);
      case GoldActivityStatus.cancelled:
        return Colors.grey;
    }
  }

  String _getTransactionTypeText(GoldActivityType type, AppLocalizations l10n) {
    switch (type) {
      case GoldActivityType.buy:
        return l10n.buy;
      case GoldActivityType.sell:
        return l10n.sell;
      case GoldActivityType.topUp:
        return l10n.topUp;
      case GoldActivityType.withdrawal:
        return l10n.withdrawal;
      case GoldActivityType.transfer:
        return l10n.transfer;
    }
  }

  String _getStatusTitle(
    GoldActivityStatus status,
    GoldActivityType type,
    AppLocalizations l10n,
  ) {
    switch (status) {
      case GoldActivityStatus.success:
        return l10n.paymentSuccessful;
      case GoldActivityStatus.pending:
        return l10n.paymentPending;
      case GoldActivityStatus.failed:
        return l10n.paymentFailed;
      case GoldActivityStatus.cancelled:
        return l10n.paymentCancelled;
    }
  }

  String _getStatusDescription(
    GoldActivityStatus status,
    GoldActivityType type,
    AppLocalizations l10n,
  ) {
    switch (status) {
      case GoldActivityStatus.success:
        if (type == GoldActivityType.buy) {
          return l10n.goldPurchaseSuccessDescription;
        } else if (type == GoldActivityType.sell) {
          return l10n.goldSellSuccessDescription;
        } else if (type == GoldActivityType.topUp) {
          return l10n.topUpSuccessDescription;
        } else if (type == GoldActivityType.transfer) {
          return l10n.transferSuccessDescription;
        } else {
          return l10n.withdrawalSuccessDescription;
        }
      case GoldActivityStatus.pending:
        return l10n.paymentPendingDescription;
      case GoldActivityStatus.failed:
        return l10n.paymentFailedDescription;
      case GoldActivityStatus.cancelled:
        return l10n.paymentCancelledDescription;
    }
  }

  Widget _buildPrimaryButton(
    BuildContext context, {
    required String text,
    VoidCallback? onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 56.h,
      child: ElevatedButton(
        onPressed: onPressed ?? () => Navigator.of(context).pop(),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFF9C74F),
          foregroundColor: Colors.black87,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildSecondaryButton(
    BuildContext context, {
    required String text,
    VoidCallback? onPressed,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: double.infinity,
      height: 56.h,
      child: OutlinedButton(
        onPressed: onPressed ?? () => Navigator.of(context).pop(),
        style: OutlinedButton.styleFrom(
          foregroundColor: isDark ? Colors.white : Colors.black87,
          side: BorderSide(
            color: isDark
                ? Colors.white.withValues(alpha: 0.2)
                : Colors.black.withValues(alpha: 0.1),
            width: 1.5,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

class ZigZagClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, 0);
    double x = 0;
    double y = 0;
    double increment = size.width / 40;

    while (x < size.width) {
      x += increment;
      y = (y == 0) ? size.height : 0;
      path.lineTo(x, y);
    }
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
