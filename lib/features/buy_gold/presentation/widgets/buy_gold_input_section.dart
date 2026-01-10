import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/utils/currency_formatter.dart';
import '../../../../../core/localization/l10n/app_localizations.dart';
import '../viewmodels/buy_gold_viewmodel.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';
import '../../../../../core/components/numeric_currency_field.dart';

class BuyGoldInputSection extends ConsumerStatefulWidget {
  final bool isDark;
  final bool isInRupiah;
  final String amount;
  final double price;

  const BuyGoldInputSection({
    super.key,
    required this.isDark,
    required this.isInRupiah,
    required this.amount,
    required this.price,
  });

  @override
  ConsumerState<BuyGoldInputSection> createState() =>
      _BuyGoldInputSectionState();
}

class _BuyGoldInputSectionState extends ConsumerState<BuyGoldInputSection> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: widget.amount == '0' ? '' : widget.amount,
    );
  }

  @override
  void didUpdateWidget(BuyGoldInputSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Sync controller if amount changed externally (e.g. from preset buttons)
    if (widget.amount != _controller.text &&
        widget.amount != oldWidget.amount) {
      _controller.text = widget.amount == '0' ? '' : widget.amount;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;
    final currencyCode = ref.watch(accountViewModelProvider).currency;
    final localeStr = Localizations.localeOf(context).toString();

    // Logic for conversion removed from View and simplified
    final notifier = ref.read(buyGoldViewModelProvider.notifier);
    final amountVal = notifier.parseAmount(
      widget.amount,
      widget.isInRupiah,
      currencyCode,
      localeStr,
    );

    String conversionText = '';
    if (widget.isInRupiah) {
      final grams = widget.price > 0 ? amountVal / widget.price : 0.0;
      conversionText = l10n.equivalentTo(
        CurrencyFormatter.toGram(grams, locale: locale),
      );
    } else {
      final fiat = amountVal * widget.price;
      conversionText = l10n.equivalentInRupiah(
        CurrencyFormatter.format(
          fiat,
          locale: locale,
          currencyCode: currencyCode,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.howMuchToBuy,
          style: AppTextStyles.bodyExtraSmall.copyWith(
            color: const Color(0xFFB8860B),
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        SizedBox(height: 16.h),
        Row(
          children: [
            Expanded(
              child: widget.isInRupiah
                  ? NumericCurrencyField(
                      controller: _controller,
                      locale: locale,
                      currencyCode: currencyCode,
                      hintText: '0',
                      isDark: widget.isDark,
                      onChanged: (numVal) {
                        ref
                            .read(buyGoldViewModelProvider.notifier)
                            .setAmount(numVal.toString());
                      },
                    )
                  : TextFormField(
                      controller: _controller,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'^\d*[.,]?\d*'),
                        ),
                      ],
                      style: AppTextStyles.heading1.copyWith(
                        fontSize: 36.sp,
                        fontWeight: FontWeight.w800,
                      ),
                      decoration: InputDecoration(
                        hintText: '0',
                        hintStyle: TextStyle(color: Colors.grey[300]),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                      onChanged: (val) => ref
                          .read(buyGoldViewModelProvider.notifier)
                          .setAmount(val),
                    ),
            ),
            if (!widget.isInRupiah)
              Text(
                ' gr',
                style: AppTextStyles.heading1.copyWith(
                  color: widget.isDark ? Colors.white70 : Colors.grey[700],
                  fontSize: 24.sp,
                ),
              ),
            if (widget.amount.isNotEmpty && widget.amount != '0')
              IconButton(
                icon: Icon(
                  Icons.cancel_rounded,
                  color: Colors.amber[200],
                  size: 28.sp,
                ),
                onPressed: () {
                  _controller.clear();
                  ref.read(buyGoldViewModelProvider.notifier).setAmount('0');
                },
              ),
          ],
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            Icon(
              Icons.swap_horiz_rounded,
              color: Colors.grey[400],
              size: 18.sp,
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                conversionText,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: widget.isDark ? Colors.white70 : Colors.black87,
                  fontWeight: FontWeight.w600,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
