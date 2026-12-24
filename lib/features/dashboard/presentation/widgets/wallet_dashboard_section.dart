import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../wallet/presentation/viewmodels/wallet_viewmodel.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';
import '../../../../core/providers/balance_visibility_provider.dart';

class WalletDashboardSection extends ConsumerWidget {
  const WalletDashboardSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final walletState = ref.watch(walletViewModelProvider);
    final currencyCode = ref.watch(accountViewModelProvider).currency;
    final locale = Localizations.localeOf(context).languageCode;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [const Color(0xFF1E1E1E), const Color(0xFF2C2C2C)]
              : [const Color(0xFFFFF9E3), const Color(0xFFFFFFFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28.r),
        boxShadow: [
          BoxShadow(
            color: const Color(
              0xFFC5A352,
            ).withValues(alpha: isDark ? 0.1 : 0.15),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(
          color: const Color(0xFFC5A352).withValues(alpha: 0.2),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(10.w),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFDBF00), Color(0xFFB8860B)],
                      ),
                      borderRadius: BorderRadius.circular(14.r),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFDBF00).withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: HugeIcon(
                      icon: HugeIcons.strokeRoundedWallet02,
                      color: Colors.white,
                      size: 20.sp,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.eWallet,
                        style: TextStyle(
                          color: isDark
                              ? Colors.white70
                              : const Color(0xFF8B6B18),
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            ref.watch(balanceVisibilityProvider)
                                ? CurrencyFormatter.format(
                                    walletState.balance,
                                    locale: locale,
                                    currencyCode: currencyCode,
                                    fromCurrency: 'IDR',
                                  )
                                : '${currencyCode == 'IDR' ? 'Rp ' : '\$'}••••••••',
                            style: TextStyle(
                              color: isDark ? Colors.white : Colors.black,
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.5,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          GestureDetector(
                            onTap: () => ref
                                .read(balanceVisibilityProvider.notifier)
                                .toggle(),
                            child: Icon(
                              ref.watch(balanceVisibilityProvider)
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              size: 16.sp,
                              color: isDark
                                  ? Colors.white54
                                  : const Color(
                                      0xFF8B6B18,
                                    ).withValues(alpha: 0.6),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D32).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: const Color(0xFF2E7D32).withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.verified_user,
                      color: const Color(0xFF2E7D32),
                      size: 14.sp,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      'Active',
                      style: TextStyle(
                        color: const Color(0xFF2E7D32),
                        fontSize: 10.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildWalletAction(
                context,
                icon: HugeIcons.strokeRoundedAdd01,
                label: l10n.topUp,
                color: const Color(0xFF1976D2),
                onTap: () => context.push('/wallet/top-up'),
                isDark: isDark,
              ),
              _buildWalletAction(
                context,
                icon: HugeIcons.strokeRoundedArrowUpRight01,
                label: l10n.withdrawal,
                color: const Color(0xFFD32F2F),
                onTap: () => context.push('/wallet/withdraw'),
                isDark: isDark,
              ),
              _buildWalletAction(
                context,
                icon: HugeIcons.strokeRoundedExchange01,
                label: l10n.transfer,
                color: const Color(0xFF6200EE),
                onTap: () => context.push('/wallet/transfer'),
                isDark: isDark,
              ),
              _buildWalletAction(
                context,
                icon: HugeIcons.strokeRoundedQrCode01,
                label: l10n.scanPay,
                color: const Color(0xFFF9A825),
                onTap: () {
                  context.push('/scan');
                },
                isDark: isDark,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWalletAction(
    BuildContext context, {
    required dynamic icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(14.w),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(18.r),
              border: Border.all(
                color: color.withValues(alpha: 0.3),
                width: 1.5,
              ),
            ),
            child: HugeIcon(icon: icon, color: color, size: 22.sp),
          ),
          SizedBox(height: 8.h),
          Text(
            label,
            style: TextStyle(
              color: isDark ? Colors.white70 : Colors.black87,
              fontSize: 10.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
