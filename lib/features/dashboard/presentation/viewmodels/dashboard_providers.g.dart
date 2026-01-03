// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(dashboardRepository)
final dashboardRepositoryProvider = DashboardRepositoryProvider._();

final class DashboardRepositoryProvider
    extends
        $FunctionalProvider<
          DashboardRepository,
          DashboardRepository,
          DashboardRepository
        >
    with $Provider<DashboardRepository> {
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
    r'01cd7672e50556b587406862d9dd7bd6e3a01208';

@ProviderFor(getGoldInvestmentUseCase)
final getGoldInvestmentUseCaseProvider = GetGoldInvestmentUseCaseProvider._();

final class GetGoldInvestmentUseCaseProvider
    extends
        $FunctionalProvider<
          GetGoldInvestmentUseCase,
          GetGoldInvestmentUseCase,
          GetGoldInvestmentUseCase
        >
    with $Provider<GetGoldInvestmentUseCase> {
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
