// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_history_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TransactionHistoryViewModel)
final transactionHistoryViewModelProvider =
    TransactionHistoryViewModelProvider._();

final class TransactionHistoryViewModelProvider
    extends
        $AsyncNotifierProvider<
          TransactionHistoryViewModel,
          TransactionHistoryState
        > {
  TransactionHistoryViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'transactionHistoryViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$transactionHistoryViewModelHash();

  @$internal
  @override
  TransactionHistoryViewModel create() => TransactionHistoryViewModel();
}

String _$transactionHistoryViewModelHash() =>
    r'1749fc0cc1e99688bf070fd407c63b2e679bfd4b';

abstract class _$TransactionHistoryViewModel
    extends $AsyncNotifier<TransactionHistoryState> {
  FutureOr<TransactionHistoryState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<TransactionHistoryState>,
              TransactionHistoryState
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<TransactionHistoryState>,
                TransactionHistoryState
              >,
              AsyncValue<TransactionHistoryState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Provider for filtered activities to ensure reactivity

@ProviderFor(filteredTransactions)
final filteredTransactionsProvider = FilteredTransactionsProvider._();

/// Provider for filtered activities to ensure reactivity

final class FilteredTransactionsProvider
    extends
        $FunctionalProvider<
          List<GoldActivity>,
          List<GoldActivity>,
          List<GoldActivity>
        >
    with $Provider<List<GoldActivity>> {
  /// Provider for filtered activities to ensure reactivity
  FilteredTransactionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filteredTransactionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filteredTransactionsHash();

  @$internal
  @override
  $ProviderElement<List<GoldActivity>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<GoldActivity> create(Ref ref) {
    return filteredTransactions(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<GoldActivity> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<GoldActivity>>(value),
    );
  }
}

String _$filteredTransactionsHash() =>
    r'd44bf0adecc1ed95c24b6520d84170261c918096';

/// Selector for grouped activities to keep View clean

@ProviderFor(groupedTransactionHistory)
final groupedTransactionHistoryProvider = GroupedTransactionHistoryFamily._();

/// Selector for grouped activities to keep View clean

final class GroupedTransactionHistoryProvider
    extends
        $FunctionalProvider<
          Map<String, List<GoldActivity>>,
          Map<String, List<GoldActivity>>,
          Map<String, List<GoldActivity>>
        >
    with $Provider<Map<String, List<GoldActivity>>> {
  /// Selector for grouped activities to keep View clean
  GroupedTransactionHistoryProvider._({
    required GroupedTransactionHistoryFamily super.from,
    required dynamic super.argument,
  }) : super(
         retry: null,
         name: r'groupedTransactionHistoryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$groupedTransactionHistoryHash();

  @override
  String toString() {
    return r'groupedTransactionHistoryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<Map<String, List<GoldActivity>>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  Map<String, List<GoldActivity>> create(Ref ref) {
    final argument = this.argument as dynamic;
    return groupedTransactionHistory(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<String, List<GoldActivity>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<String, List<GoldActivity>>>(
        value,
      ),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is GroupedTransactionHistoryProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$groupedTransactionHistoryHash() =>
    r'31d318e094626b6ad13c727667d0a36740f0d64e';

/// Selector for grouped activities to keep View clean

final class GroupedTransactionHistoryFamily extends $Family
    with $FunctionalFamilyOverride<Map<String, List<GoldActivity>>, dynamic> {
  GroupedTransactionHistoryFamily._()
    : super(
        retry: null,
        name: r'groupedTransactionHistoryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Selector for grouped activities to keep View clean

  GroupedTransactionHistoryProvider call(dynamic l10n) =>
      GroupedTransactionHistoryProvider._(argument: l10n, from: this);

  @override
  String toString() => r'groupedTransactionHistoryProvider';
}
