// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'portfolio_di.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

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
