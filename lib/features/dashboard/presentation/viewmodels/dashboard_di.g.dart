// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_di.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Gold Price Remote Data Source Provider

@ProviderFor(goldPriceRemoteDataSource)
final goldPriceRemoteDataSourceProvider = GoldPriceRemoteDataSourceProvider._();

/// Gold Price Remote Data Source Provider

final class GoldPriceRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          GoldPriceRemoteDataSource,
          GoldPriceRemoteDataSource,
          GoldPriceRemoteDataSource
        >
    with $Provider<GoldPriceRemoteDataSource> {
  /// Gold Price Remote Data Source Provider
  GoldPriceRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'goldPriceRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$goldPriceRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<GoldPriceRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GoldPriceRemoteDataSource create(Ref ref) {
    return goldPriceRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoldPriceRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoldPriceRemoteDataSource>(value),
    );
  }
}

String _$goldPriceRemoteDataSourceHash() =>
    r'ab6574c34374cf37a406603204bf139be146cb58';

/// Currency Remote Data Source Provider

@ProviderFor(currencyRemoteDataSource)
final currencyRemoteDataSourceProvider = CurrencyRemoteDataSourceProvider._();

/// Currency Remote Data Source Provider

final class CurrencyRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          CurrencyRemoteDataSource,
          CurrencyRemoteDataSource,
          CurrencyRemoteDataSource
        >
    with $Provider<CurrencyRemoteDataSource> {
  /// Currency Remote Data Source Provider
  CurrencyRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currencyRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currencyRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<CurrencyRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CurrencyRemoteDataSource create(Ref ref) {
    return currencyRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CurrencyRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CurrencyRemoteDataSource>(value),
    );
  }
}

String _$currencyRemoteDataSourceHash() =>
    r'1feb3d358e2179ae205b9d7fa6b99788b1f2a5ea';

/// Dashboard Repository Provider

@ProviderFor(dashboardRepository)
final dashboardRepositoryProvider = DashboardRepositoryProvider._();

/// Dashboard Repository Provider

final class DashboardRepositoryProvider
    extends
        $FunctionalProvider<
          DashboardRepository,
          DashboardRepository,
          DashboardRepository
        >
    with $Provider<DashboardRepository> {
  /// Dashboard Repository Provider
  DashboardRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dashboardRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dashboardRepositoryHash();

  @$internal
  @override
  $ProviderElement<DashboardRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DashboardRepository create(Ref ref) {
    return dashboardRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DashboardRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DashboardRepository>(value),
    );
  }
}

String _$dashboardRepositoryHash() =>
    r'be56399dd143778d7a01201e7de722710edb8ecb';

/// Get Gold Investment Use Case Provider

@ProviderFor(getGoldInvestmentUseCase)
final getGoldInvestmentUseCaseProvider = GetGoldInvestmentUseCaseProvider._();

/// Get Gold Investment Use Case Provider

final class GetGoldInvestmentUseCaseProvider
    extends
        $FunctionalProvider<
          GetGoldInvestmentUseCase,
          GetGoldInvestmentUseCase,
          GetGoldInvestmentUseCase
        >
    with $Provider<GetGoldInvestmentUseCase> {
  /// Get Gold Investment Use Case Provider
  GetGoldInvestmentUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getGoldInvestmentUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getGoldInvestmentUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetGoldInvestmentUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetGoldInvestmentUseCase create(Ref ref) {
    return getGoldInvestmentUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetGoldInvestmentUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetGoldInvestmentUseCase>(value),
    );
  }
}

String _$getGoldInvestmentUseCaseHash() =>
    r'fcacf597482d346ef9a84220a30a0f27c9271666';

@ProviderFor(dashboardDio)
@Deprecated('Use goldPriceRemoteDataSource instead')
final dashboardDioProvider = DashboardDioProvider._();

@Deprecated('Use goldPriceRemoteDataSource instead')
final class DashboardDioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  DashboardDioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dashboardDioProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dashboardDioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return dashboardDio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$dashboardDioHash() => r'8a9a28108e7f1baf0bd91c27bcea540f76db5888';

@ProviderFor(currencyDio)
@Deprecated('Use currencyRemoteDataSource instead')
final currencyDioProvider = CurrencyDioProvider._();

@Deprecated('Use currencyRemoteDataSource instead')
final class CurrencyDioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  CurrencyDioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currencyDioProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currencyDioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return currencyDio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$currencyDioHash() => r'7195ec02f4342c0eb8fb528e20b7c954df58c9c6';

@ProviderFor(dashboardRemoteDataSource)
@Deprecated('Use goldPriceRemoteDataSource instead')
final dashboardRemoteDataSourceProvider = DashboardRemoteDataSourceProvider._();

@Deprecated('Use goldPriceRemoteDataSource instead')
final class DashboardRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          GoldPriceRemoteDataSource,
          GoldPriceRemoteDataSource,
          GoldPriceRemoteDataSource
        >
    with $Provider<GoldPriceRemoteDataSource> {
  DashboardRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dashboardRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dashboardRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<GoldPriceRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GoldPriceRemoteDataSource create(Ref ref) {
    return dashboardRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoldPriceRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoldPriceRemoteDataSource>(value),
    );
  }
}

String _$dashboardRemoteDataSourceHash() =>
    r'e4365354778f2c29b9a20df361ecb39ce8051a5f';
