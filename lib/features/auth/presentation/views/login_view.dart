// ignore_for_file: use_build_context_synchronously

import 'package:animate_do/animate_do.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/utils/auth_error_mapper.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/components/app_text_field.dart';
import '../../../../core/components/app_button.dart';
import '../../../../core/components/app_toast.dart';
import '../widgets/auth_logo.dart';
import '../widgets/social_login_button.dart';
import '../viewmodels/auth_viewmodel.dart';

class LoginView extends ConsumerStatefulWidget {
  const LoginView({super.key});

  @override
  ConsumerState<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends ConsumerState<LoginView> {
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isEmailLogin = false; // Default to Phone
  bool _isGoogleLoading = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLogin() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    // Close keyboard
    FocusScope.of(context).unfocus();

    if (_isEmailLogin) {
      final email = _emailController.text.trim();
      final password = _passwordController.text;
      ref.read(authViewModelProvider.notifier).signInWithEmail(email, password);
    } else {
      var phone = _phoneController.text.trim();
      if (phone.startsWith('0')) {
        phone = phone.substring(1);
      }
      if (!phone.startsWith('+62')) {
        phone = '+62$phone';
      }

      ref.read(authViewModelProvider.notifier).signInWithPhone(phone, (
        verificationId,
        resendToken,
      ) {
        context.push(
          '/otp',
          extra: {
            'verificationId': verificationId,
            'phoneNumber': phone,
            'resendToken': resendToken, // Pass resendToken to OtpView
          },
        );
      });
    }
  }

  void _onForgotPassword() {
    final email = _emailController.text.trim();
    if (email.isEmpty) {
      AppToast.show(context, 'Please enter your email first', isError: true);
      return;
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      AppToast.show(context, 'Invalid email format', isError: true);
      return;
    }

    ref
        .read(authViewModelProvider.notifier)
        .sendPasswordResetEmail(email)
        .then((_) {
          final l10n = AppLocalizations.of(context)!;
          AppToast.show(context, l10n.forgotPasswordSuccess, isSuccess: true);
        })
        .catchError((e) {
          AppToast.show(
            context,
            AuthErrorMapper.getMessage(e, context),
            isError: true,
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final authState = ref.watch(authViewModelProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    ref.listen(authViewModelProvider, (previous, next) {
      if (next is AsyncError) {
        AppToast.show(
          context,
          AuthErrorMapper.getMessage(next.error!, context),
          isError: true,
        );
      } else if (next is AsyncData && next.value != null) {
        // Navigate if it's email login or social login (no phone)
        if (_isEmailLogin || next.value!.phoneNumber == null) {
          context.go('/');
        }
      }
    });

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: isDark
                          ? [
                              AppColors.backgroundDark,
                              AppColors.primaryDark.withValues(alpha: 0.3),
                              AppColors.backgroundDark,
                            ]
                          : [
                              AppColors.background,
                              AppColors.primary.withValues(alpha: 0.1),
                              AppColors.background,
                            ],
                    ),
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 80.h),
                        const AuthLogo(),
                        SizedBox(height: 40.h),
                        FadeInLeft(
                          duration: const Duration(milliseconds: 800),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.welcomeBack,
                                style: AppTextStyles.heading1.copyWith(
                                  color: isDark
                                      ? AppColors.textPrimaryDark
                                      : AppColors.textPrimary,
                                  fontSize: 32.sp,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                l10n.loginTagline,
                                style: AppTextStyles.bodyMedium.copyWith(
                                  color: isDark
                                      ? AppColors.textSecondaryDark
                                      : AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 30.h),
                        // Login Type Toggle
                        Container(
                          padding: EdgeInsets.all(4.w),
                          decoration: BoxDecoration(
                            color: isDark
                                ? Colors.white.withValues(alpha: 0.05)
                                : Colors.black.withValues(alpha: 0.05),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () =>
                                      setState(() => _isEmailLogin = false),
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 12.h,
                                    ),
                                    decoration: BoxDecoration(
                                      color: !_isEmailLogin
                                          ? (isDark
                                                ? AppColors.primary
                                                : Colors.white)
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(8.r),
                                      boxShadow: !_isEmailLogin && !isDark
                                          ? [
                                              BoxShadow(
                                                color: Colors.black.withValues(
                                                  alpha: 0.05,
                                                ),
                                                blurRadius: 4,
                                                offset: const Offset(0, 2),
                                              ),
                                            ]
                                          : null,
                                    ),
                                    child: Text(
                                      l10n.phoneNumber,
                                      textAlign: TextAlign.center,
                                      style: AppTextStyles.bodyMedium.copyWith(
                                        color: !_isEmailLogin
                                            ? (isDark
                                                  ? Colors.white
                                                  : AppColors.primary)
                                            : (isDark
                                                  ? Colors.white60
                                                  : Colors.black54),
                                        fontWeight: !_isEmailLogin
                                            ? FontWeight.bold
                                            : FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () =>
                                      setState(() => _isEmailLogin = true),
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 12.h,
                                    ),
                                    decoration: BoxDecoration(
                                      color: _isEmailLogin
                                          ? (isDark
                                                ? AppColors.primary
                                                : Colors.white)
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(8.r),
                                      boxShadow: _isEmailLogin && !isDark
                                          ? [
                                              BoxShadow(
                                                color: Colors.black.withValues(
                                                  alpha: 0.05,
                                                ),
                                                blurRadius: 4,
                                                offset: const Offset(0, 2),
                                              ),
                                            ]
                                          : null,
                                    ),
                                    child: Text(
                                      l10n.email,
                                      textAlign: TextAlign.center,
                                      style: AppTextStyles.bodyMedium.copyWith(
                                        color: _isEmailLogin
                                            ? (isDark
                                                  ? Colors.white
                                                  : AppColors.primary)
                                            : (isDark
                                                  ? Colors.white60
                                                  : Colors.black54),
                                        fontWeight: _isEmailLogin
                                            ? FontWeight.bold
                                            : FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 30.h),
                        FadeInUp(
                          duration: const Duration(milliseconds: 800),
                          delay: const Duration(milliseconds: 200),
                          child: Column(
                            children: [
                              if (_isEmailLogin) ...[
                                AppTextField(
                                  controller: _emailController,
                                  title: l10n.emailAddress,
                                  isRequired: true,
                                  hintText: l10n.enterYourEmail,
                                  isDark: isDark,
                                  keyboardType: TextInputType.emailAddress,
                                  validator: (value) {
                                    if (value != null && value.isNotEmpty) {
                                      final emailRegex = RegExp(
                                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                                      );
                                      if (!emailRegex.hasMatch(value)) {
                                        return l10n.invalidEmail;
                                      }
                                    }
                                    return null;
                                  },
                                  icon: HugeIcon(
                                    icon: HugeIcons.strokeRoundedMail01,
                                    color: AppColors.primary,
                                    size: 24.sp,
                                  ),
                                ),
                                SizedBox(height: 20.h),
                                AppTextField(
                                  controller: _passwordController,
                                  title: l10n.password,
                                  isRequired: true,
                                  hintText: l10n.enterYourPassword,
                                  isDark: isDark,
                                  obscureText: true,
                                  keyboardType: TextInputType.visiblePassword,
                                  validator: (value) {
                                    if (value != null && value.length < 6) {
                                      return l10n.passwordTooShort;
                                    }
                                    return null;
                                  },
                                  icon: HugeIcon(
                                    icon: HugeIcons.strokeRoundedLockPassword,
                                    color: AppColors.primary,
                                    size: 24.sp,
                                  ),
                                ),
                                if (_isEmailLogin) ...[
                                  SizedBox(height: 12.h),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: TextButton(
                                      onPressed: _onForgotPassword,
                                      child: Text(
                                        l10n.forgotPassword,
                                        style: AppTextStyles.bodySmall.copyWith(
                                          color: AppColors.primary,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ] else
                                AppTextField(
                                  controller: _phoneController,
                                  title: l10n.phonePlaceholder,
                                  isRequired: true,
                                  hintText: l10n.phonePlaceholder,
                                  isDark: isDark,
                                  keyboardType: TextInputType.phone,
                                  validator: (value) {
                                    if (value != null && value.length < 9) {
                                      return l10n.invalidPhone;
                                    }
                                    return null;
                                  },
                                  icon: HugeIcon(
                                    icon: HugeIcons.strokeRoundedSmartPhone01,
                                    color: AppColors.primary,
                                    size: 24.sp,
                                  ),
                                  prefixText: '+62 ',
                                ),
                              SizedBox(height: 24.h),
                              AppButton(
                                text: l10n.login,
                                onPressed: _onLogin,
                                isLoading:
                                    authState is AsyncLoading &&
                                    !_isGoogleLoading,
                              ),

                              SizedBox(height: 30.h),
                              _buildDivider(l10n, isDark),
                              SizedBox(height: 30.h),
                              SocialLoginButton(
                                onTap: () async {
                                  setState(() => _isGoogleLoading = true);
                                  await ref
                                      .read(authViewModelProvider.notifier)
                                      .signInWithGoogle();
                                  if (mounted) {
                                    setState(() => _isGoogleLoading = false);
                                  }
                                },
                                label: 'Google',
                                isLoading: _isGoogleLoading,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 60.h),
                        FadeInUp(
                          duration: const Duration(milliseconds: 800),
                          delay: const Duration(milliseconds: 400),
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  l10n.dontHaveAccount,
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    color: isDark
                                        ? AppColors.textSecondaryDark
                                        : AppColors.textSecondary,
                                  ),
                                ),
                                TextButton(
                                  onPressed: () => context.push('/register'),
                                  child: Text(
                                    l10n.registerNow,
                                    style: AppTextStyles.bodyMedium.copyWith(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 40.h),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDivider(AppLocalizations l10n, bool isDark) {
    return Row(
      children: [
        Expanded(
          child: Divider(
            color: isDark
                ? Colors.white.withValues(alpha: 0.1)
                : Colors.grey.withValues(alpha: 0.3),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Text(
            l10n.orLoginWith,
            style: AppTextStyles.bodySmall.copyWith(
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondary,
            ),
          ),
        ),
        Expanded(
          child: Divider(
            color: isDark
                ? Colors.white.withValues(alpha: 0.1)
                : Colors.grey.withValues(alpha: 0.3),
          ),
        ),
      ],
    );
  }
}
