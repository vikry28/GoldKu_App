import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/components/app_text_field.dart';
import '../../../../core/components/app_button.dart';
import '../../../../core/components/app_toast.dart';
import '../viewmodels/security_view_model.dart';

class ChangePasswordDialog extends ConsumerStatefulWidget {
  const ChangePasswordDialog({super.key});

  @override
  ConsumerState<ChangePasswordDialog> createState() =>
      _ChangePasswordDialogState();
}

class _ChangePasswordDialogState extends ConsumerState<ChangePasswordDialog> {
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    final l10n = AppLocalizations.of(context)!;

    if (_passwordController.text.isEmpty) {
      AppToast.show(context, l10n.enterNewPassword, isSuccess: false);
      return;
    }

    if (_passwordController.text != _confirmController.text) {
      AppToast.show(context, l10n.passwordsDoNotMatch, isSuccess: false);
      return;
    }

    setState(() => _isLoading = true);

    try {
      await ref
          .read(securityViewModelProvider.notifier)
          .changePassword(_passwordController.text);
      if (mounted) {
        AppToast.show(context, l10n.passwordChangedSuccess, isSuccess: true);
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        AppToast.show(context, e.toString(), isSuccess: false);
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Dialog(
      backgroundColor: isDark ? AppColors.surfaceDark : Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.r)),
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.changePassword,
              style: AppTextStyles.heading3,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
            AppTextField(
              controller: _passwordController,
              hintText: l10n.newPassword,
              isDark: isDark,
              obscureText: true,
            ),
            SizedBox(height: 16.h),
            AppTextField(
              controller: _confirmController,
              hintText: l10n.confirmNewPassword,
              isDark: isDark,
              obscureText: true,
            ),
            SizedBox(height: 32.h),
            AppButton(
              text: l10n.confirm,
              onPressed: _handleSubmit,
              isLoading: _isLoading,
            ),
            SizedBox(height: 12.h),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                l10n.cancel,
                style: AppTextStyles.bodyMedium.copyWith(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
