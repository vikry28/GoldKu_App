import 'dart:math';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goldku_app/core/components/app_image.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../wallet/presentation/viewmodels/wallet_viewmodel.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/providers/balance_visibility_provider.dart';

class DashboardWalletCard extends ConsumerStatefulWidget {
  const DashboardWalletCard({super.key});

  @override
  ConsumerState<DashboardWalletCard> createState() =>
      _DashboardWalletCardState();
}

class _DashboardWalletCardState extends ConsumerState<DashboardWalletCard> {
  bool _isFlipped = false;

  List<CardThemeData> _getThemes(AppLocalizations l10n) => [
    CardThemeData(
      name: l10n.themeDark,
      gradient: const LinearGradient(
        colors: [Color(0xFF1A1A1A), Color(0xFF333333)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      accentColor: const Color(0xFFC5A352),
    ),
    CardThemeData(
      name: l10n.themeGold,
      gradient: const LinearGradient(
        colors: [Color(0xFFB8860B), Color(0xFFDAA520)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      accentColor: Colors.white,
    ),
    CardThemeData(
      name: l10n.themeBlue,
      gradient: const LinearGradient(
        colors: [Color(0xFF0D47A1), Color(0xFF1976D2)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      accentColor: Colors.white,
    ),
    CardThemeData(
      name: l10n.themeMidnight,
      image: AppAssets.cardBackground,
      accentColor: const Color(0xFFC5A352),
    ),
  ];

  void _toggleFlip() {
    setState(() {
      _isFlipped = !_isFlipped;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final walletState = ref.watch(walletViewModelProvider);
    final accountState = ref.watch(accountViewModelProvider);
    final currencyCode = accountState.currency;
    final locale = Localizations.localeOf(context).languageCode;
    final l10n = AppLocalizations.of(context)!;
    final themes = _getThemes(l10n);
    final currentTheme = themes[accountState.cardThemeIndex % themes.length];

    return GestureDetector(
      onTap: _toggleFlip,
      child: TweenAnimationBuilder<double>(
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutBack,
        tween: Tween<double>(begin: 0, end: _isFlipped ? pi : 0),
        builder: (context, value, child) {
          final isBack = value > pi / 2;
          return Transform(
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001) // perspective
              ..rotateY(value),
            alignment: Alignment.center,
            child: isBack
                ? Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()
                      ..rotateY(pi), // flip back content
                    child: _buildBackCard(isDark, l10n, currentTheme),
                  )
                : _buildFrontCard(
                    isDark,
                    l10n,
                    walletState.balance,
                    currencyCode,
                    locale,
                    currentTheme,
                    accountState.user?.goldkuPayCardNumber,
                  ),
          );
        },
      ),
    );
  }

  Widget _buildFrontCard(
    bool isDark,
    AppLocalizations l10n,
    int balance,
    String currencyCode,
    String locale,
    CardThemeData theme,
    String? cardNumber,
  ) {
    return Container(
      width: double.infinity,
      height: 190.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28.r),
        gradient: theme.image == null ? theme.gradient : null,
        image: theme.image != null
            ? DecorationImage(
                image: AssetImage(theme.image!),
                fit: BoxFit.cover,
              )
            : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      padding: EdgeInsets.all(24.w),
      child: Stack(
        children: [
          // Decorative elements
          Positioned(
            right: -50,
            top: -50,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: theme.accentColor.withValues(alpha: 0.1),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppImage(
                    imageUrl: AppAssets.logoTransfran,
                    height: 30.h,
                    width: 30.w,
                    color: Colors.white,
                  ),
                  const HugeIcon(
                    icon: HugeIcons.strokeRoundedWifi02,
                    color: Colors.white70,
                    size: 24,
                  ),
                ],
              ),
              const Spacer(),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'GoldKu Pay',
                          style: TextStyle(
                            color: Colors.white60,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            children: [
                              Text(
                                ref.watch(balanceVisibilityProvider)
                                    ? CurrencyFormatter.format(
                                        balance,
                                        locale: locale,
                                        currencyCode: currencyCode,
                                        fromCurrency: 'IDR',
                                      )
                                    : '${currencyCode == 'IDR' ? 'Rp ' : '\$'}••••••••',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 24.sp,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  AppImage(
                    imageUrl:
                        'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2a/Mastercard-logo.svg/1280px-Mastercard-logo.svg.png',
                    width: 40.w,
                    height: 30.h,
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    cardNumber ?? '••••  ••••  ••••  2026',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15.sp,
                      letterSpacing: 2,
                      fontFamily: 'monospace',
                    ),
                  ),
                  Text(
                    '12/28',
                    style: TextStyle(
                      color: Colors.white60,
                      fontSize: 12.sp,
                      fontFamily: 'monospace',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBackCard(
    bool isDark,
    AppLocalizations l10n,
    CardThemeData theme,
  ) {
    return Container(
      width: double.infinity,
      height: 190.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28.r),
        gradient: theme.image == null ? theme.gradient : null,
        image: theme.image != null
            ? DecorationImage(
                image: AssetImage(theme.image!),
                fit: BoxFit.cover,
              )
            : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 25.h),
          Container(height: 40.h, width: double.infinity, color: Colors.black),
          SizedBox(height: 20.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 150.w,
                      height: 30.h,
                      color: Colors.white.withValues(alpha: 0.1),
                      alignment: Alignment.centerRight,
                      padding: EdgeInsets.only(right: 8.w),
                      child: const Text(
                        '123',
                        style: TextStyle(
                          color: Colors.white,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'CVV',
                      style: TextStyle(color: Colors.white60, fontSize: 10.sp),
                    ),
                  ],
                ),
                SizedBox(height: 15.h),
                Text(
                  '${l10n.cardIssuedBy}\n${l10n.cardSecureDesc}',
                  style: TextStyle(color: Colors.white30, fontSize: 9.sp),
                ),
                SizedBox(height: 5.h),
                Align(
                  alignment: Alignment.bottomRight,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      HugeIcon(
                        icon: HugeIcons.strokeRoundedShield01,
                        color: theme.accentColor.withValues(alpha: 0.5),
                        size: 14.sp,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        l10n.secureLabel,
                        style: TextStyle(
                          color: theme.accentColor.withValues(alpha: 0.5),
                          fontSize: 10.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CardThemeData {
  final String name;
  final Gradient? gradient;
  final String? image;
  final Color accentColor;

  CardThemeData({
    required this.name,
    this.gradient,
    this.image,
    required this.accentColor,
  });
}
