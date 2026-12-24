// ignore_for_file: use_build_context_synchronously

import 'package:animate_do/animate_do.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../../../../core/utils/auth_error_mapper.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/components/app_text_field.dart';
import '../../../../core/components/app_button.dart';
import '../../../../core/components/app_toast.dart';
import '../../../../core/components/app_dropdown_field.dart';
import '../viewmodels/auth_viewmodel.dart';

class RegisterView extends ConsumerStatefulWidget {
  const RegisterView({super.key});

  @override
  ConsumerState<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends ConsumerState<RegisterView> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isEmailRegister = false;
  String? _selectedOutlet;

  final List<String> _outletKeys = [
    'outletJakartaCentral',
    'outletJakartaSouth',
    'outletJakartaWest',
    'outletJakartaNorth',
    'outletJakartaEast',
    'outletBandung',
    'outletSurabaya',
    'outletMedan',
    'outletMakassar',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onRegister() {
    final l10n = AppLocalizations.of(context)!;
    if (_formKey.currentState?.validate() ?? false) {
      if (_selectedOutlet == null) {
        AppToast.show(context, l10n.pleaseSelectOutlet, isError: true);
        return;
      }

      final name = _nameController.text.trim();

      if (_isEmailRegister) {
        final email = _emailController.text.trim();
        final password = _passwordController.text;
        ref
            .read(authViewModelProvider.notifier)
            .signUpWithEmail(email, password, name, _selectedOutlet!);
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
              'name': name,
              'phoneNumber': phone,
              'verificationId': verificationId,
              'resendToken': resendToken,
              'outlet': _selectedOutlet,
            },
          );
        });
      }
    }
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
        if (_isEmailRegister) {
          ref
              .read(authViewModelProvider.notifier)
              .sendEmailVerification()
              .then((_) {
                context.go('/email-verification');
              })
              .catchError((e) {
                AppToast.show(
                  context,
                  l10n.failedToSendVerificationEmail(
                    AuthErrorMapper.getMessage(e, context),
                  ),
                  isError: true,
                );
              });
        }
      }
    });

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      appBar: AppCustomBar(title: '', isDark: isDark, showBackButton: true),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              FadeInDown(
                child: Text(
                  l10n.createAccount,
                  style: AppTextStyles.heading1.copyWith(
                    color: isDark
                        ? AppColors.textPrimaryDark
                        : AppColors.textPrimary,
                    fontSize: 32.sp,
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              FadeInDown(
                delay: const Duration(milliseconds: 100),
                child: Text(
                  l10n.registerTagline,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondary,
                  ),
                ),
              ),
              SizedBox(height: 30.h),
              // Register Type Toggle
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
                        onTap: () => setState(() => _isEmailRegister = false),
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                          decoration: BoxDecoration(
                            color: !_isEmailRegister
                                ? (isDark ? AppColors.primary : Colors.white)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(8.r),
                            boxShadow: !_isEmailRegister && !isDark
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
                              color: !_isEmailRegister
                                  ? (isDark ? Colors.white : AppColors.primary)
                                  : (isDark ? Colors.white60 : Colors.black54),
                              fontWeight: !_isEmailRegister
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _isEmailRegister = true),
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                          decoration: BoxDecoration(
                            color: _isEmailRegister
                                ? (isDark ? AppColors.primary : Colors.white)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(8.r),
                            boxShadow: _isEmailRegister && !isDark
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
                              color: _isEmailRegister
                                  ? (isDark ? Colors.white : AppColors.primary)
                                  : (isDark ? Colors.white60 : Colors.black54),
                              fontWeight: _isEmailRegister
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
                child: AppTextField(
                  controller: _nameController,
                  title: l10n.fullNamePlaceholder,
                  isRequired: true,
                  hintText: l10n.fullNamePlaceholder,
                  isDark: isDark,
                  validator: (value) {
                    if (value != null && value.length < 3) {
                      return l10n.nameTooShort;
                    }
                    return null;
                  },
                  icon: HugeIcon(
                    icon: HugeIcons.strokeRoundedUser,
                    color: AppColors.primary,
                    size: 24.sp,
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              FadeInUp(
                delay: const Duration(milliseconds: 50),
                child: AppDropdownField<String>(
                  title: l10n.outlet,
                  isRequired: true,
                  isDark: isDark,
                  hintText: l10n.selectOutlet,
                  value: _selectedOutlet,
                  items: _outletKeys.map((key) {
                    return DropdownMenuItem(
                      value: key,
                      child: Text(_getOutletName(key, l10n)),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedOutlet = value;
                    });
                  },
                  icon: HugeIcon(
                    icon: HugeIcons.strokeRoundedStore01,
                    color: AppColors.primary,
                    size: 24.sp,
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              FadeInUp(
                delay: const Duration(milliseconds: 100),
                child: _isEmailRegister
                    ? Column(
                        children: [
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
                        ],
                      )
                    : AppTextField(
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
              ),
              SizedBox(height: 40.h),
              FadeInUp(
                delay: const Duration(milliseconds: 200),
                child: AppButton(
                  text: _isEmailRegister
                      ? l10n.registerNow
                      : l10n.continueVerification,
                  onPressed: _onRegister,
                  isLoading: authState is AsyncLoading,
                ),
              ),
              SizedBox(height: 30.h),
              FadeInUp(
                delay: const Duration(milliseconds: 300),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        l10n.alreadyHaveAccount,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: isDark
                              ? AppColors.textSecondaryDark
                              : AppColors.textSecondary,
                        ),
                      ),
                      TextButton(
                        onPressed: () => context.pop(),
                        child: Text(
                          l10n.loginNow,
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
    );
  }

  String _getOutletName(String key, AppLocalizations l10n) {
    switch (key) {
      case 'outletJakartaCentral':
        return l10n.outletJakartaCentral;
      case 'outletJakartaSouth':
        return l10n.outletJakartaSouth;
      case 'outletJakartaWest':
        return l10n.outletJakartaWest;
      case 'outletJakartaNorth':
        return l10n.outletJakartaNorth;
      case 'outletJakartaEast':
        return l10n.outletJakartaEast;
      case 'outletBandung':
        return l10n.outletBandung;
      case 'outletSurabaya':
        return l10n.outletSurabaya;
      case 'outletMedan':
        return l10n.outletMedan;
      case 'outletMakassar':
        return l10n.outletMakassar;
      default:
        return key;
    }
  }
}
