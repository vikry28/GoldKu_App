import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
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
  late FocusNode _focusNode;

  TextEditingController get _controller =>
      widget.controller ?? _internalController;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _internalController = TextEditingController();

    if (widget.initialValue != null && widget.initialValue! > 0) {
      _controller.text = _formatValue(widget.initialValue!);
    }

    _focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    if (_focusNode.hasFocus) {
      // Select all text when focused for easier editing
      _controller.selection = TextSelection(
        baseOffset: 0,
        extentOffset: _controller.text.length,
      );
    }
  }

  String _formatValue(num value) {
    if (widget.currencyCode == 'IDR') {
      final formatter = NumberFormat.decimalPattern('id_ID');
      return formatter.format(value.round());
    } else {
      final formatter = NumberFormat.decimalPattern('en_US');
      formatter.minimumFractionDigits = 0;
      formatter.maximumFractionDigits = 2;
      return formatter.format(value);
    }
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
    final isDark = widget.isDark;
    final isIDR = widget.currencyCode == 'IDR';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.05),
        ),
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
        ],
      ),
      child: Row(
        children: [
          Text(
            isIDR ? 'Rp' : '\$',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white38 : Colors.grey[400],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextFormField(
              controller: _controller,
              focusNode: _focusNode,
              keyboardType: TextInputType.numberWithOptions(decimal: !isIDR),
              inputFormatters: [
                if (isIDR)
                  FilteringTextInputFormatter.digitsOnly
                else
                  FilteringTextInputFormatter.allow(RegExp(r'^\d*[.,]?\d*')),
                _CurrencyInputFormatter(
                  isIDR: isIDR,
                  onChanged: (val) {
                    widget.onChanged?.call(val);
                  },
                ),
              ],
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                color: isDark ? Colors.white : Colors.black,
              ),
              decoration: InputDecoration(
                hintText: widget.hintText ?? '0',
                hintStyle: TextStyle(
                  color: isDark ? Colors.white10 : Colors.black12,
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
  final bool isIDR;
  final Function(num) onChanged;

  _CurrencyInputFormatter({required this.isIDR, required this.onChanged});

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) {
      onChanged(0);
      return newValue;
    }

    String cleanText = newValue.text.replaceAll(RegExp(r'[^0-9.]'), '');
    if (isIDR) {
      cleanText = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    }

    final value = num.tryParse(cleanText) ?? 0;
    onChanged(value);

    // We don't want to format while typing too aggressively because it messes with the cursor
    // But for IDR we can add dots easily.
    if (isIDR) {
      final formatter = NumberFormat.decimalPattern('id_ID');
      final formatted = formatter.format(value.round());
      return TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
    }

    return newValue;
  }
}
