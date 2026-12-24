import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../../../../core/components/app_button.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../data/models/payment_method.dart';
import '../viewmodels/wallet_viewmodel.dart';
import '../../../../core/components/payment_method_tile.dart';

class PaymentMethodView extends ConsumerStatefulWidget {
  final List<PaymentType>? allowedTypes;

  const PaymentMethodView({super.key, this.allowedTypes});

  @override
  ConsumerState<PaymentMethodView> createState() => _PaymentMethodViewState();
}

class _PaymentMethodViewState extends ConsumerState<PaymentMethodView> {
  String? _selectedMethodId;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final walletState = ref.watch(walletViewModelProvider);
    final l10n = AppLocalizations.of(context)!;

    // Filter Logic
    var methodsList = walletState.paymentMethods;
    if (widget.allowedTypes != null) {
      methodsList = methodsList
          .where((m) => widget.allowedTypes!.contains(m.type))
          .toList();
    }

    // Grouping Logic
    final Map<PaymentType, List<PaymentMethod>> groupedMethods = {};
    for (var method in methodsList) {
      if (!groupedMethods.containsKey(method.type)) {
        groupedMethods[method.type] = [];
      }
      groupedMethods[method.type]!.add(method);
    }

    return Scaffold(
      // Use standard colors or theme
      backgroundColor: isDark ? const Color(0xFF101010) : Colors.grey[50],
      appBar: AppCustomBar(
        title: l10n.selectPaymentMethod, // L10n
        isDark: isDark,
        showBackButton: true,
      ),
      body: walletState.isLoading
          ? Center(
              child: SizedBox(
                height: 30.w,
                width: 30.w,
                child: const CircularProgressIndicator(),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: groupedMethods.isEmpty
                      ? Center(
                          child: Text(
                            "No payment methods available",
                            style: AppTextStyles.bodyMedium,
                          ),
                        )
                      : ListView.builder(
                          padding: EdgeInsets.all(20.w),
                          itemCount: groupedMethods.keys.length,
                          itemBuilder: (context, index) {
                            final type = groupedMethods.keys.elementAt(index);
                            final methods = groupedMethods[type]!;

                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(
                                    bottom: 12.h,
                                    top: index == 0 ? 0 : 16.h,
                                  ),
                                  child: Text(
                                    _getTypeName(type, l10n),
                                    style: AppTextStyles.bodyMedium.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: isDark
                                          ? Colors.white70
                                          : Colors.grey[800],
                                    ),
                                  ),
                                ),
                                ...methods.map(
                                  (method) => PaymentMethodTile(
                                    method: method,
                                    isSelected: _selectedMethodId == method.id,
                                    onTap: () {
                                      setState(() {
                                        _selectedMethodId = method.id;
                                      });
                                    },
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                ),
                Container(
                  padding: EdgeInsets.all(20.w),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, -5),
                      ),
                    ],
                  ),
                  child: SafeArea(
                    child: AppButton(
                      text: l10n.confirmSelection, // L10n
                      onPressed: _selectedMethodId == null
                          ? null
                          : () {
                              context.pop(_selectedMethodId);
                            },
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  String _getTypeName(PaymentType type, AppLocalizations l10n) {
    switch (type) {
      case PaymentType.bankTransfer:
        return l10n.bankTransferType;
      case PaymentType.eWallet:
        return l10n.eWalletType;
      case PaymentType.retail:
        return l10n.retailType;
      case PaymentType.qris:
        return l10n.qrisType;
      case PaymentType.creditCard:
        return 'Kartu Kredit'; // Or add to l10n
    }
  }
}
