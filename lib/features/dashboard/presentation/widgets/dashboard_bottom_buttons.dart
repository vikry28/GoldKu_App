import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n/app_localizations.dart';

class DashboardBottomButtons extends StatelessWidget {
  final AppLocalizations l10n;
  final VoidCallback onSell;
  final VoidCallback onBuy;

  const DashboardBottomButtons({
    super.key,
    required this.l10n,
    required this.onSell,
    required this.onBuy,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildButton(
            text: l10n.sellGold,
            isOutline: true,
            onTap: onSell,
          ),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: _buildButton(
            text: l10n.buyGold,
            isOutline: false,
            onTap: onBuy,
          ),
        ),
      ],
    );
  }

  Widget _buildButton({
    required String text,
    required bool isOutline,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48.h,
        decoration: BoxDecoration(
          color: isOutline ? Colors.white : const Color(0xFFFBBC05),
          borderRadius: BorderRadius.circular(12),
          border: isOutline ? Border.all(color: Colors.grey[200]!) : null,
          boxShadow: !isOutline
              ? [
                  BoxShadow(
                    color: const Color(0xFFFBBC05).withValues(alpha: 0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Center(
          child: Text(
            text,
            style: AppTextStyles.bodyMedium.copyWith(
              color: isOutline ? const Color(0xFF8B6B18) : Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
