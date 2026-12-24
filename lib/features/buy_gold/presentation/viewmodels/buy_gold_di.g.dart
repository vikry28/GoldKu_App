// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'buy_gold_di.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(buyGoldRepository)
final buyGoldRepositoryProvider = BuyGoldRepositoryProvider._();

final class BuyGoldRepositoryProvider
    extends
        $FunctionalProvider<
          BuyGoldRepository,
          BuyGoldRepository,
          BuyGoldRepository
        >
    with $Provider<BuyGoldRepository> {
  BuyGoldRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'buyGoldRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$buyGoldRepositoryHash();

  @$internal
  @override
  $ProviderElement<BuyGoldRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BuyGoldRepository create(Ref ref) {
    return buyGoldRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BuyGoldRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BuyGoldRepository>(value),
    );
  }
}

String _$buyGoldRepositoryHash() => r'7d362643e69e232b1bbc2651d07550c8ea2594b7';

@ProviderFor(buyGoldUseCase)
final buyGoldUseCaseProvider = BuyGoldUseCaseProvider._();

final class BuyGoldUseCaseProvider
    extends $FunctionalProvider<BuyGoldUseCase, BuyGoldUseCase, BuyGoldUseCase>
    with $Provider<BuyGoldUseCase> {
  BuyGoldUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'buyGoldUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$buyGoldUseCaseHash();

  @$internal
  @override
  $ProviderElement<BuyGoldUseCase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  BuyGoldUseCase create(Ref ref) {
    return buyGoldUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BuyGoldUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BuyGoldUseCase>(value),
    );
  }
}

String _$buyGoldUseCaseHash() => r'fef13a9214e6a1ebffa1779effff82ce217051aa';
