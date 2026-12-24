import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../constants/app_colors.dart';
import '../utils/currency_formatter.dart';

typedef OnCurrencyChanged = void Function(num value);

class NumericCurrencyField extends StatefulWidget {
  final num? initialValue;
  final String locale;
  final String currencyCode;
  final String? hintText;
  final OnCurrencyChanged? onChanged;
  final FormFieldValidator<String>? validator;
  final TextEditingController? controller;
  final bool isDark;

  const NumericCurrencyField({
    super.key,
    this.initialValue,
    this.locale = CurrencyFormatter.localeID,
    this.currencyCode = 'IDR',
    this.hintText,
    this.onChanged,
    this.validator,
    this.controller,
    this.isDark = false,
  });

  @override
  State<NumericCurrencyField> createState() => _NumericCurrencyFieldState();
}

class _NumericCurrencyFieldState extends State<NumericCurrencyField> {
  late final TextEditingController _internalController;
  late final FocusNode _focusNode;

  TextEditingController get _controller =>
      widget.controller ?? _internalController;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode()..addListener(() => setState(() {}));
    _internalController = TextEditingController();

    if (widget.initialValue != null && widget.initialValue! > 0) {
      _controller.text = _formatValue(widget.initialValue!);
    }
  }

  String _formatValue(num value) {
    if (widget.currencyCode == 'IDR') {
      return NumberFormat.decimalPattern('id_ID').format(value.round());
    }
    return NumberFormat('#,##0.##', 'en_US').format(value);
  }

  @override
  void dispose() {
    _focusNode.dispose();
    if (widget.controller == null) {
      _internalController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeIsDark = Theme.of(context).brightness == Brightness.dark;
    final isDark = widget.isDark || themeIsDark;
    final isIDR = widget.currencyCode == 'IDR';
    final borderColor = _focusNode.hasFocus
        ? AppColors.primary
        : (isDark ? Colors.white.withValues(alpha: 0.1) : Colors.grey.shade300);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            isIDR ? 'Rp' : '\$',
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white60 : Colors.grey.shade500,
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: TextFormField(
              controller: _controller,
              focusNode: _focusNode,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                _CurrencyInputFormatter(onChanged: widget.onChanged),
              ],
              style: TextStyle(
                fontSize: 28.sp,
                fontWeight: FontWeight.w700,
                height: 1.2,
                color: isDark ? Colors.white : Colors.black,
              ),
              cursorColor: AppColors.primary,
              decoration: InputDecoration(
                hintText: widget.hintText ?? '0',
                hintStyle: TextStyle(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white24 : Colors.grey.shade300,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CurrencyInputFormatter extends TextInputFormatter {
  final OnCurrencyChanged? onChanged;

  _CurrencyInputFormatter({this.onChanged});

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) {
      onChanged?.call(0);
      return newValue;
    }

    final raw = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    final value = num.tryParse(raw) ?? 0;

    onChanged?.call(value);

    final formatted = NumberFormat.decimalPattern('id_ID').format(value);

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
