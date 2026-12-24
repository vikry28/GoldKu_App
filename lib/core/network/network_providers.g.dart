// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'network_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Dio instance for Gold Price API (metals.dev)

@ProviderFor(goldPriceDio)
final goldPriceDioProvider = GoldPriceDioProvider._();

/// Dio instance for Gold Price API (metals.dev)

final class GoldPriceDioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// Dio instance for Gold Price API (metals.dev)
  GoldPriceDioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'goldPriceDioProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$goldPriceDioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return goldPriceDio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$goldPriceDioHash() => r'dd97be2cd1a1e7cd86b86598e5e8aa43cacf9b04';

/// Dio instance for Currency Exchange API (currencyapi.com)

@ProviderFor(currencyExchangeDio)
final currencyExchangeDioProvider = CurrencyExchangeDioProvider._();

/// Dio instance for Currency Exchange API (currencyapi.com)

final class CurrencyExchangeDioProvider
    extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// Dio instance for Currency Exchange API (currencyapi.com)
  CurrencyExchangeDioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currencyExchangeDioProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currencyExchangeDioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return currencyExchangeDio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$currencyExchangeDioHash() =>
    r'93a8f3b022f509fdd158b5466c4ab3cfd36046b1';

/// Dio instance for general API calls

@ProviderFor(generalDio)
final generalDioProvider = GeneralDioProvider._();

/// Dio instance for general API calls

final class GeneralDioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// Dio instance for general API calls
  GeneralDioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'generalDioProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$generalDioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return generalDio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$generalDioHash() => r'de57b07e2f9f3e5bd88348960a654d9904c9da8f';
