import 'package:animate_do/animate_do.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/components/app_button.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../../../../core/components/app_toast.dart';
import '../../../../core/utils/auth_error_mapper.dart';
import '../viewmodels/auth_viewmodel.dart';

class EmailVerificationView extends ConsumerStatefulWidget {
  const EmailVerificationView({super.key});

  @override
  ConsumerState<EmailVerificationView> createState() =>
      _EmailVerificationViewState();
}

class _EmailVerificationViewState extends ConsumerState<EmailVerificationView> {
  bool _isLoading = false;
  bool _isResending = false;

  Future<void> _checkVerification() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _isLoading = true);
    try {
      final isVerified = await ref
          .read(authViewModelProvider.notifier)
          .checkEmailVerified();
      if (isVerified) {
        if (mounted) {
          AppToast.show(context, l10n.verificationSuccessful, isSuccess: true);
          context.go('/face-verification');
        }
      } else {
        if (mounted) {
          AppToast.show(context, l10n.emailNotVerifiedYet, isSuccess: false);
        }
      }
    } catch (e) {
      if (mounted) {
        AppToast.show(
          context,
          AuthErrorMapper.getMessage(e, context),
          isSuccess: false,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _resendEmail() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _isResending = true);
    try {
      await ref.read(authViewModelProvider.notifier).sendEmailVerification();
      if (mounted) {
        AppToast.show(context, l10n.emailVerificationResent, isSuccess: true);
      }
    } catch (e) {
      if (mounted) {
        AppToast.show(
          context,
          AuthErrorMapper.getMessage(e, context),
          isSuccess: false,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isResending = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // We assume the user is logged in (but not verified) so we can get email
    final l10n = AppLocalizations.of(context)!;
    final authState = ref.watch(authViewModelProvider);
    final email = authState.value?.email ?? 'your email';
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      appBar: AppCustomBar(
        title: '',
        isDark: isDark,
        showBackButton: true,
        onBack: () {
          ref.read(authViewModelProvider.notifier).signOut();
          context.go('/login');
        },
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 40.h),
            FadeInDown(
              child: Container(
                padding: EdgeInsets.all(24.w),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: HugeIcon(
                  icon: HugeIcons.strokeRoundedMail01,
                  size: 64.sp,
                  color: AppColors.primary,
                ),
              ),
            ),
            SizedBox(height: 32.h),
            FadeInDown(
              delay: const Duration(milliseconds: 100),
              child: Text(
                l10n.verifyYourEmail,
                style: AppTextStyles.heading2.copyWith(
                  color: isDark ? Colors.white : Colors.black,
                  fontSize: 24.sp,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 16.h),
            FadeInDown(
              delay: const Duration(milliseconds: 200),
              child: Text(
                l10n.emailVerificationSentTo(email),
                style: AppTextStyles.bodyMedium.copyWith(
                  color: isDark ? Colors.white70 : Colors.black54,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 40.h),
            FadeInUp(
              delay: const Duration(milliseconds: 300),
              child: AppButton(
                text: l10n.iHaveVerified,
                onPressed: _checkVerification,
                isLoading: _isLoading,
              ),
            ),
            SizedBox(height: 20.h),
            FadeInUp(
              delay: const Duration(milliseconds: 400),
              child: TextButton(
                onPressed: _isResending ? null : _resendEmail,
                child: _isResending
                    ? SizedBox(
                        width: 16.w,
                        height: 16.w,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.primary,
                        ),
                      )
                    : Text(
                        l10n.resendEmail,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
