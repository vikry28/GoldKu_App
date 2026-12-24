import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:collection/collection.dart';
import '../../../dashboard/presentation/viewmodels/dashboard_viewmodel.dart';
import '../viewmodels/buy_gold_viewmodel.dart';

part 'gold_confirmation_viewmodel.g.dart';

class GoldConfirmationData {
  final double unitPrice;
  final double grams;
  final double subtotal;
  final double adminFee;
  final double total;
  final String? paymentMethodName;
  final String? paymentMethodDetail;
  final String? bankName;
  final String? bankAccountDetail;
  final double goldBalance;

  GoldConfirmationData({
    required this.unitPrice,
    required this.grams,
    required this.subtotal,
    required this.adminFee,
    required this.total,
    this.paymentMethodName,
    this.paymentMethodDetail,
    this.bankName,
    this.bankAccountDetail,
    required this.goldBalance,
  });
}

@riverpod
class GoldConfirmationViewModel extends _$GoldConfirmationViewModel {
  @override
  GoldConfirmationData build() {
    final buyState = ref.watch(buyGoldViewModelProvider);
    final dashboardData = ref.watch(dashboardViewModelProvider).asData?.value;

    if (dashboardData == null) {
      return GoldConfirmationData(
        unitPrice: 0,
        grams: 0,
        subtotal: 0,
        adminFee: 0,
        total: 0,
        goldBalance: 0,
      );
    }

    final investment = dashboardData.investment;
    final unitPrice = buyState.isBuy ? buyState.buyPrice : buyState.sellPrice;
    final grams = buyState.grams;
    final subtotal = buyState.subtotal;
    final adminFee = buyState.adminFee;
    final total = buyState.total;

    // Payment/Bank details
    String? paymentMethodName;
    String? paymentMethodDetail;
    String? bankName;
    String? bankAccountDetail;

    if (buyState.isBuy) {
      final method = buyState.paymentMethods.firstWhereOrNull(
        (m) => m.id == buyState.selectedPaymentMethod,
      );
      if (method != null) {
        paymentMethodName = method.name;
        paymentMethodDetail = method.description;
      }
    } else {
      final bank = buyState.bankAccounts.firstWhereOrNull(
        (b) => b.id == buyState.selectedBankAccountId,
      );
      if (bank != null) {
        bankName = bank.bankName;
        bankAccountDetail = '${bank.accountNumber} a/n ${bank.ownerName}';
      }
    }

    return GoldConfirmationData(
      unitPrice: unitPrice,
      grams: grams,
      subtotal: subtotal,
      adminFee: adminFee,
      total: total,
      paymentMethodName: paymentMethodName,
      paymentMethodDetail: paymentMethodDetail,
      bankName: bankName,
      bankAccountDetail: bankAccountDetail,
      goldBalance: investment.totalGoldGram,
    );
  }
}
