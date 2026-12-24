import 'dart:async';
import 'package:animate_do/animate_do.dart';
import '../../../../core/components/app_custom_bar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/components/app_button.dart';
import '../../../../core/components/app_toast.dart';
import '../../../../core/utils/auth_error_mapper.dart';
import '../viewmodels/auth_viewmodel.dart';

class OtpView extends ConsumerStatefulWidget {
  final Map<String, dynamic>? extra;
  const OtpView({super.key, this.extra});

  @override
  ConsumerState<OtpView> createState() => _OtpViewState();
}

class _OtpViewState extends ConsumerState<OtpView> {
  final List<TextEditingController> _controllers = List.generate(
    6,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  late String _verificationId;
  int? _resendToken;
  late String _phoneNumber;
  String? _name;
  String? _outlet;

  Timer? _timer;
  int _start = 60;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _verificationId = widget.extra?['verificationId'] ?? '';
    _resendToken = widget.extra?['resendToken'];
    _phoneNumber = widget.extra?['phoneNumber'] ?? '';
    _name = widget.extra?['name'];
    _outlet = widget.extra?['outlet'];
    _startTimer();
  }

  void _startTimer() {
    setState(() {
      _start = 60;
      _canResend = false;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_start == 0) {
        setState(() {
          _timer?.cancel();
          _canResend = true;
        });
      } else {
        setState(() {
          _start--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _onOtpChanged(int index, String value) {
    if (value.length == 1 && index < 5) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }

    // Auto submit if all filled
    if (_controllers.every((c) => c.text.isNotEmpty)) {
      _verifyOtp();
    }
  }

  void _verifyOtp() {
    final otp = _controllers.map((c) => c.text).join();
    ref
        .read(authViewModelProvider.notifier)
        .verifyOtp(_verificationId, otp, name: _name, outlet: _outlet);
  }

  void _resendCode() {
    if (!_canResend) return;

    ref.read(authViewModelProvider.notifier).signInWithPhone(_phoneNumber, (
      verificationId,
      resendToken,
    ) {
      setState(() {
        _verificationId = verificationId;
        _resendToken = resendToken;
      });
      AppToast.show(
        context,
        AppLocalizations.of(context)!.verificationSuccessful,
        isSuccess: true,
      );
      _startTimer();
    }, forceResendingToken: _resendToken);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final authState = ref.watch(authViewModelProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    ref.listen(authViewModelProvider, (previous, next) {
      if (next is AsyncData && next.value != null) {
        AppToast.show(
          context,
          AppLocalizations.of(context)!.verificationSuccessful,
          isSuccess: true,
        );
        if (_name != null && _name!.isNotEmpty) {
          context.go('/face-verification');
        } else {
          context.go('/');
        }
      }
      if (next is AsyncError) {
        AppToast.show(
          context,
          AuthErrorMapper.getMessage(next.error!, context),
          isError: true,
        );
      }
    });

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      appBar: AppCustomBar(title: '', isDark: isDark, showBackButton: true),
      body: Stack(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20.h),
                FadeInDown(
                  child: Text(
                    l10n.otpVerification,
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
                  child: RichText(
                    text: TextSpan(
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondary,
                      ),
                      children: [
                        TextSpan(text: '${l10n.otpDesc} '),
                        TextSpan(
                          text: _phoneNumber,
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 50.h),
                FadeInUp(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(
                      6,
                      (index) => _buildOtpBox(index, isDark),
                    ),
                  ),
                ),
                SizedBox(height: 40.h),
                FadeInUp(
                  delay: const Duration(milliseconds: 200),
                  child: AppButton(
                    text: l10n.verify,
                    onPressed: authState is AsyncLoading ? null : _verifyOtp,
                    isLoading: authState is AsyncLoading,
                  ),
                ),
                SizedBox(height: 30.h),
                FadeInUp(
                  delay: const Duration(milliseconds: 300),
                  child: Center(
                    child: Column(
                      children: [
                        Text(
                          l10n.dontReceiveCode,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: isDark
                                ? AppColors.textSecondaryDark
                                : AppColors.textSecondary,
                          ),
                        ),
                        TextButton(
                          onPressed: _canResend ? _resendCode : null,
                          child: Text(
                            _canResend
                                ? l10n.resendCode
                                : '${l10n.resendCode} ($_start s)',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: _canResend
                                  ? AppColors.primary
                                  : (isDark
                                        ? AppColors.textSecondaryDark
                                        : AppColors.textSecondary),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOtpBox(int index, bool isDark) {
    return Container(
      width: 48.w,
      height: 56.h,
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.05)
            : Colors.white.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: _focusNodes[index].hasFocus
              ? AppColors.primary
              : isDark
              ? Colors.white.withValues(alpha: 0.1)
              : Colors.grey.withValues(alpha: 0.2),
          width: 2,
        ),
      ),
      child: TextField(
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        style: AppTextStyles.heading3.copyWith(
          color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimary,
        ),
        maxLength: 1,
        onChanged: (value) => _onOtpChanged(index, value),
        decoration: const InputDecoration(
          counterText: '',
          border: InputBorder.none,
        ),
      ),
    );
  }
}
