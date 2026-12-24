import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../constants/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../../features/wallet/data/models/payment_method.dart';

class PaymentMethodSelector extends StatelessWidget {
  final PaymentMethod? selectedMethod;
  final String label;
  final bool isDark;
  final VoidCallback onTap;

  const PaymentMethodSelector({
    super.key,
    required this.selectedMethod,
    required this.label,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        SizedBox(height: 12.h),
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 44.w,
                  height: 44.w,
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: selectedMethod != null
                      ? Image.asset(
                          selectedMethod!.iconPath,
                          errorBuilder: (context, error, stackTrace) =>
                              HugeIcon(
                                icon: _getFallbackIcon(selectedMethod!.type),
                                color: AppColors.primary,
                                size: 20.sp,
                              ),
                        )
                      : HugeIcon(
                          icon: HugeIcons.strokeRoundedCreditCard,
                          color: AppColors.primary,
                          size: 20.sp,
                        ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Text(
                    selectedMethod?.name ?? 'Pilih Metode Pembayaran',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: selectedMethod != null
                          ? (isDark ? Colors.white : Colors.black)
                          : Colors.grey,
                      fontWeight: selectedMethod != null
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ),
                Icon(Icons.arrow_forward_ios, size: 16.sp, color: Colors.grey),
              ],
            ),
          ),
        ),
      ],
    );
  }

  dynamic _getFallbackIcon(PaymentType type) {
    switch (type) {
      case PaymentType.bankTransfer:
        return HugeIcons.strokeRoundedBank;
      case PaymentType.eWallet:
        return HugeIcons.strokeRoundedWallet01;
      case PaymentType.retail:
        return HugeIcons.strokeRoundedStore02;
      case PaymentType.qris:
        return HugeIcons.strokeRoundedQrCode01;
      case PaymentType.creditCard:
        return HugeIcons.strokeRoundedCreditCard;
    }
  }
}
