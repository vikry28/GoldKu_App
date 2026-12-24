import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../localization/l10n/app_localizations.dart';
import '../constants/app_colors.dart';

class AppTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final Widget? icon;
  final TextInputType keyboardType;
  final String? prefixText;
  final bool isDark;
  final bool obscureText;
  final String? Function(String?)? validator;
  final String? title;
  final bool isRequired;

  const AppTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.isDark,
    this.icon,
    this.keyboardType = TextInputType.text,
    this.prefixText,
    this.obscureText = false,
    this.validator,
    this.title,
    this.isRequired = false,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _isObscured;

  @override
  void initState() {
    super.initState();
    _isObscured = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      validator: (value) {
        if (widget.isRequired && (value == null || value.isEmpty)) {
          final l10n = AppLocalizations.of(context)!;
          return '${widget.title ?? widget.hintText} ${l10n.requiredField}';
        }
        return widget.validator?.call(value);
      },
      initialValue: widget.controller.text,
      builder: (FormFieldState<String> state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.title != null) ...[
              Row(
                children: [
                  Text(
                    widget.title!,
                    style: TextStyle(
                      color: widget.isDark
                          ? AppColors.textPrimaryDark
                          : AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                      fontSize: 14.sp,
                    ),
                  ),
                  if (widget.isRequired)
                    Text(
                      ' *',
                      style: TextStyle(
                        color: AppColors.error,
                        fontWeight: FontWeight.bold,
                        fontSize: 14.sp,
                      ),
                    ),
                ],
              ),
              SizedBox(height: 8.h),
            ],
            Container(
              decoration: BoxDecoration(
                color: widget.isDark
                    ? Colors.white.withValues(alpha: 0.05)
                    : Colors.white.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: state.hasError
                      ? AppColors.error
                      : widget.isDark
                      ? Colors.white.withValues(alpha: 0.1)
                      : Colors.grey.withValues(alpha: 0.2),
                ),
              ),
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: TextFormField(
                controller: widget.controller,
                keyboardType: widget.keyboardType,
                obscureText: _isObscured,
                textInputAction: TextInputAction.next,
                textAlignVertical: TextAlignVertical.center,
                onChanged: (value) {
                  state.didChange(value);
                },
                style: TextStyle(
                  color: widget.isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: widget.hintText,
                  hintStyle: TextStyle(
                    color: widget.isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondary,
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 16.h),
                  isDense: true,
                  icon: widget.icon,
                  prefixText: widget.prefixText,
                  prefixStyle: TextStyle(
                    color: widget.isDark
                        ? AppColors.textPrimaryDark
                        : AppColors.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                  suffixIcon: widget.obscureText
                      ? IconButton(
                          icon: Icon(
                            _isObscured
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: widget.isDark
                                ? AppColors.textSecondaryDark
                                : AppColors.textSecondary,
                          ),
                          onPressed: () {
                            setState(() {
                              _isObscured = !_isObscured;
                            });
                          },
                        )
                      : null,
                ),
              ),
            ),
            if (state.hasError)
              Padding(
                padding: EdgeInsets.only(top: 6.h, left: 4.w),
                child: Text(
                  state.errorText!,
                  style: TextStyle(color: AppColors.error, fontSize: 12.sp),
                ),
              ),
          ],
        );
      },
    );
  }
}
