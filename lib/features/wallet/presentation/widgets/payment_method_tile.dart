import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/payment_method.dart';

class PaymentMethodTile extends StatelessWidget {
  final PaymentMethod method;
  final bool isSelected;
  final VoidCallback onTap;

  const PaymentMethodTile({
    super.key,
    required this.method,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected
                ? AppColors.primary
                : (isDark ? Colors.white10 : Colors.grey[200]!),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            // Icon
            Container(
              width: 44.w,
              height: 44.w,
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: isDark ? Colors.white10 : Colors.grey[50],
                shape: BoxShape.circle,
              ),
              child: Image.asset(
                method.iconPath,
                errorBuilder: (context, error, stackTrace) {
                  // Fallback if asset missing
                  return HugeIcon(
                    icon: _getFallbackIcon(method.type),
                    color: isDark ? Colors.white : Colors.black,
                    size: 20.sp,
                  );
                },
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    method.name,
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  if (method.description.isNotEmpty)
                    Text(
                      method.description,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: isDark ? Colors.white54 : Colors.grey,
                        fontSize: 10.sp,
                      ),
                    ),
                ],
              ),
            ),
            if (isSelected)
              HugeIcon(
                icon: HugeIcons.strokeRoundedTick01,
                color: AppColors.primary,
                size: 24.sp,
              ),
          ],
        ),
      ),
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
