import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:intl/intl.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../dashboard/domain/entities/gold_investment.dart';
import '../viewmodels/transaction_history_viewmodel.dart';
import '../../../../core/components/app_toast.dart';
import '../../../../core/components/app_confirm_dialog.dart';

class TransactionHistoryCard extends ConsumerWidget {
  final GoldActivity activity;
  final bool isDark;
  final String currencyCode;

  const TransactionHistoryCard({
    super.key,
    required this.activity,
    required this.isDark,
    required this.currencyCode,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = Localizations.localeOf(context).languageCode;
    final l10n = AppLocalizations.of(context)!;

    Color color;
    Color bgColor;
    String prefix;
    dynamic iconData;

    switch (activity.type) {
      case GoldActivityType.buy:
        iconData = HugeIcons.strokeRoundedGold;
        color = const Color(0xFFC5A352);
        bgColor = const Color(0xFFFFF8E1);
        prefix = '+';
        break;
      case GoldActivityType.sell:
        iconData = HugeIcons.strokeRoundedMoneySend02;
        color = const Color(0xFF2E7D32);
        bgColor = const Color(0xFFE8F5E9);
        prefix = '-';
        break;
      case GoldActivityType.topUp:
        iconData = HugeIcons.strokeRoundedWalletAdd01;
        color = const Color(0xFF1976D2);
        bgColor = const Color(0xFFE3F2FD);
        prefix = '';
        break;
      case GoldActivityType.withdrawal:
        iconData = HugeIcons.strokeRoundedWalletRemove01;
        color = const Color(0xFFD32F2F);
        bgColor = const Color(0xFFFFEBEE);
        prefix = '';
        break;
      case GoldActivityType.transfer:
        iconData = HugeIcons.strokeRoundedMoneySend02;
        color = const Color(0xFF9C27B0);
        bgColor = const Color(0xFFF3E5F5);
        prefix = '-';
        break;
    }

    String statusText;
    Color statusColor;
    switch (activity.status) {
      case GoldActivityStatus.success:
        statusText = l10n.success;
        statusColor = const Color(0xFF2E7D32);
        break;
      case GoldActivityStatus.pending:
        statusText = l10n.pending;
        statusColor = const Color(0xFFF9A825);
        break;
      case GoldActivityStatus.failed:
        statusText = l10n.failed;
        statusColor = const Color(0xFFD32F2F);
        break;
      case GoldActivityStatus.cancelled:
        statusText = l10n.cancelled;
        statusColor = Colors.grey;
        break;
    }

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: isDark
            ? []
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: Column(
        children: [
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Icon Section
                Container(
                  padding: EdgeInsets.all(15.w),
                  decoration: BoxDecoration(
                    color: isDark ? color.withValues(alpha: 0.15) : bgColor,
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Center(
                    child: HugeIcon(icon: iconData, color: color, size: 24.sp),
                  ),
                ),
                SizedBox(width: 16.w),
                // Middle Content Section
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        activity.getLocalizedTitle(l10n),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: isDark ? Colors.white : Colors.black,
                          fontWeight: FontWeight.w800,
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        activity.formattedId,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: color.withValues(alpha: 0.8),
                          fontSize: 9.sp,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        DateFormat('dd MMM yyyy, HH:mm').format(activity.date),
                        style: TextStyle(
                          color: const Color(0xFF9EA3AE),
                          fontSize: 10.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                // Right Side Section (Status & Amount)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Text(
                        statusText,
                        style: TextStyle(
                          color: statusColor,
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        if (activity.type == GoldActivityType.buy ||
                            activity.type == GoldActivityType.sell) ...[
                          Text(
                            '$prefix${CurrencyFormatter.toGram(activity.amountGram, locale: locale)}',
                            style: TextStyle(
                              color: color,
                              fontWeight: FontWeight.w900,
                              fontSize: 12.sp,
                            ),
                          ),
                          SizedBox(height: 2.h),
                        ],
                        Text(
                          CurrencyFormatter.format(
                            activity.totalPrice,
                            locale: locale,
                            currencyCode: currencyCode,
                            fromCurrency: activity.currency,
                          ),
                          style: TextStyle(
                            color: isDark ? Colors.white70 : Colors.black87,
                            fontWeight: FontWeight.bold,
                            fontSize: 12.sp,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (activity.status == GoldActivityStatus.pending) ...[
            SizedBox(height: 12.h),
            Divider(
              height: 1.h,
              color: isDark
                  ? Colors.white12
                  : Colors.black.withValues(alpha: 0.05),
            ),
            SizedBox(height: 12.h),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () => _onCancelTransaction(context, ref, l10n),
                style: TextButton.styleFrom(
                  backgroundColor: Colors.red.withValues(alpha: 0.1),
                  foregroundColor: Colors.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    side: const BorderSide(color: Colors.red, width: 0.5),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                ),
                child: Text(
                  l10n.cancelTransaction,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _onCancelTransaction(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) {
    AppConfirmDialog.show(
      context,
      title: l10n.cancelTransaction,
      message: l10n.cancelTransactionConfirm,
      confirmText: l10n.cancelTransaction,
      cancelText: l10n.back,
      isDangerous: true,
      onConfirm: () async {
        try {
          await ref
              .read(transactionHistoryViewModelProvider.notifier)
              .cancelTransaction(activity.id);

          if (context.mounted) {
            AppToast.show(context, l10n.transactionCancelled, isSuccess: true);
          }
        } catch (e) {
          if (context.mounted) {
            AppToast.show(context, '${l10n.transactionCancelFailed}: $e');
          }
        }
      },
    );
  }
}
