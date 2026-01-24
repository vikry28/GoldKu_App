// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'portfolio_di.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(goldRepository)
final goldRepositoryProvider = GoldRepositoryProvider._();

final class GoldRepositoryProvider
    extends $FunctionalProvider<GoldRepository, GoldRepository, GoldRepository>
    with $Provider<GoldRepository> {
  GoldRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'goldRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$goldRepositoryHash();

  @$internal
  @override
  $ProviderElement<GoldRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GoldRepository create(Ref ref) {
    return goldRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoldRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoldRepository>(value),
    );
  }
}

String _$goldRepositoryHash() => r'cd8460d7f6830e64cb9dec82ec8bbc5bfc0f77ef';

@ProviderFor(getTransactionsPaginatedUseCase)
final getTransactionsPaginatedUseCaseProvider =
    GetTransactionsPaginatedUseCaseProvider._();

final class GetTransactionsPaginatedUseCaseProvider
    extends
        $FunctionalProvider<
          GetTransactionsPaginatedUseCase,
          GetTransactionsPaginatedUseCase,
          GetTransactionsPaginatedUseCase
        >
    with $Provider<GetTransactionsPaginatedUseCase> {
  GetTransactionsPaginatedUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getTransactionsPaginatedUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getTransactionsPaginatedUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetTransactionsPaginatedUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetTransactionsPaginatedUseCase create(Ref ref) {
    return getTransactionsPaginatedUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetTransactionsPaginatedUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetTransactionsPaginatedUseCase>(
        value,
      ),
    );
  }
}

String _$getTransactionsPaginatedUseCaseHash() =>
    r'3107aaa0cee82e710a0ed35db132a9b8428f2a77';

@ProviderFor(exportReportUseCase)
final exportReportUseCaseProvider = ExportReportUseCaseProvider._();

final class ExportReportUseCaseProvider
    extends
        $FunctionalProvider<
          ExportReportUseCase,
          ExportReportUseCase,
          ExportReportUseCase
        >
    with $Provider<ExportReportUseCase> {
  ExportReportUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'exportReportUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$exportReportUseCaseHash();

  @$internal
  @override
  $ProviderElement<ExportReportUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ExportReportUseCase create(Ref ref) {
    return exportReportUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ExportReportUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ExportReportUseCase>(value),
    );
  }
}

String _$exportReportUseCaseHash() =>
    r'2cbca00fbff78dc4f28465732fe4776833ea34da';
