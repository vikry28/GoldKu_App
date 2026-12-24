// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider for real-time currency exchange rate
/// Automatically updates every 5 minutes and when currency changes

@ProviderFor(CurrencyNotifier)
final currencyProvider = CurrencyNotifierProvider._();

/// Provider for real-time currency exchange rate
/// Automatically updates every 5 minutes and when currency changes
final class CurrencyNotifierProvider
    extends $NotifierProvider<CurrencyNotifier, double> {
  /// Provider for real-time currency exchange rate
  /// Automatically updates every 5 minutes and when currency changes
  CurrencyNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currencyProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currencyNotifierHash();

  @$internal
  @override
  CurrencyNotifier create() => CurrencyNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(double value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<double>(value),
    );
  }
}

String _$currencyNotifierHash() => r'20514b8bff63dddfc9026a62a686fa13cb216a40';

/// Provider for real-time currency exchange rate
/// Automatically updates every 5 minutes and when currency changes

abstract class _$CurrencyNotifier extends $Notifier<double> {
  double build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<double, double>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<double, double>,
              double,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Provider for currency formatter function
/// Automatically updates when currency or exchange rate changes

@ProviderFor(currencyFormatter)
final currencyFormatterProvider = CurrencyFormatterProvider._();

/// Provider for currency formatter function
/// Automatically updates when currency or exchange rate changes

final class CurrencyFormatterProvider
    extends
        $FunctionalProvider<
          String Function(num),
          String Function(num),
          String Function(num)
        >
    with $Provider<String Function(num)> {
  /// Provider for currency formatter function
  /// Automatically updates when currency or exchange rate changes
  CurrencyFormatterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currencyFormatterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currencyFormatterHash();

  @$internal
  @override
  $ProviderElement<String Function(num)> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  String Function(num) create(Ref ref) {
    return currencyFormatter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String Function(num) value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String Function(num)>(value),
    );
  }
}

String _$currencyFormatterHash() => r'c6daa02b12c4227a6c1703fc17709914311d9119';

/// Provider for gram formatter function

@ProviderFor(gramFormatter)
final gramFormatterProvider = GramFormatterProvider._();

/// Provider for gram formatter function

final class GramFormatterProvider
    extends
        $FunctionalProvider<
          String Function(num, {int fractionDigits}),
          String Function(num, {int fractionDigits}),
          String Function(num, {int fractionDigits})
        >
    with $Provider<String Function(num, {int fractionDigits})> {
  /// Provider for gram formatter function
  GramFormatterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gramFormatterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gramFormatterHash();

  @$internal
  @override
  $ProviderElement<String Function(num, {int fractionDigits})> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  String Function(num, {int fractionDigits}) create(Ref ref) {
    return gramFormatter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String Function(num, {int fractionDigits}) value) {
    return $ProviderOverride(
      origin: this,
      providerOverride:
          $SyncValueProvider<String Function(num, {int fractionDigits})>(value),
    );
  }
}

String _$gramFormatterHash() => r'990eac8f275deee718e3a3ae2752f23c0b6c23b8';

/// Provider for converting between currencies

@ProviderFor(currencyConverter)
final currencyConverterProvider = CurrencyConverterProvider._();

/// Provider for converting between currencies

final class CurrencyConverterProvider
    extends
        $FunctionalProvider<
          double Function(num, String, String),
          double Function(num, String, String),
          double Function(num, String, String)
        >
    with $Provider<double Function(num, String, String)> {
  /// Provider for converting between currencies
  CurrencyConverterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currencyConverterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currencyConverterHash();

  @$internal
  @override
  $ProviderElement<double Function(num, String, String)> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  double Function(num, String, String) create(Ref ref) {
    return currencyConverter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(double Function(num, String, String) value) {
    return $ProviderOverride(
      origin: this,
      providerOverride:
          $SyncValueProvider<double Function(num, String, String)>(value),
    );
  }
}

String _$currencyConverterHash() => r'7ecaea8cd5439508f57f12856504d26b2f6e6076';
