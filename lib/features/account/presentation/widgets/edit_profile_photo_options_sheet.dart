import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import 'edit_profile_modern_option.dart';

class EditProfilePhotoOptionsSheet extends StatelessWidget {
  final bool hasPhoto;
  final VoidCallback onPreview;
  final VoidCallback onCamera;
  final VoidCallback onGallery;
  final VoidCallback onFile;
  final VoidCallback onRemove;

  const EditProfilePhotoOptionsSheet({
    super.key,
    required this.hasPhoto,
    required this.onPreview,
    required this.onCamera,
    required this.onGallery,
    required this.onFile,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32.r)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: isDark ? Colors.white24 : Colors.black12,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            l10n.changePhoto,
            style: AppTextStyles.heading3.copyWith(
              color: isDark ? Colors.white : Colors.black,
              fontSize: 20.sp,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            l10n.selectPhotoSource,
            style: AppTextStyles.bodyMedium.copyWith(
              color: isDark ? Colors.white70 : Colors.black54,
            ),
          ),
          SizedBox(height: 32.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              if (hasPhoto)
                EditProfileModernOption(
                  icon: HugeIcons.strokeRoundedView,
                  title: l10n.previewPhoto,
                  isDark: isDark,
                  onTap: onPreview,
                ),
              EditProfileModernOption(
                icon: HugeIcons.strokeRoundedCamera01,
                title: l10n.takePhoto,
                isDark: isDark,
                onTap: onCamera,
              ),
              EditProfileModernOption(
                icon: HugeIcons.strokeRoundedImageAdd01,
                title: l10n.chooseFromGallery,
                isDark: isDark,
                onTap: onGallery,
              ),
            ],
          ),
          SizedBox(height: 20.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              EditProfileModernOption(
                icon: HugeIcons.strokeRoundedFolder01,
                title: l10n.chooseFromFile,
                isDark: isDark,
                onTap: onFile,
              ),
              if (hasPhoto)
                EditProfileModernOption(
                  icon: HugeIcons.strokeRoundedDelete02,
                  title: l10n.removePhoto,
                  isDark: isDark,
                  color: Colors.redAccent,
                  onTap: onRemove,
                ),
            ],
          ),
          SizedBox(height: 32.h),
        ],
      ),
    );
  }
}
