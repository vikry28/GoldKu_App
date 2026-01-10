// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'education_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(educationRepository)
final educationRepositoryProvider = EducationRepositoryProvider._();

final class EducationRepositoryProvider
    extends
        $FunctionalProvider<
          EducationRepository,
          EducationRepository,
          EducationRepository
        >
    with $Provider<EducationRepository> {
  EducationRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'educationRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$educationRepositoryHash();

  @$internal
  @override
  $ProviderElement<EducationRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  EducationRepository create(Ref ref) {
    return educationRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EducationRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EducationRepository>(value),
    );
  }
}

String _$educationRepositoryHash() =>
    r'8d5717d0f90094a254b2fb98c0c3c272ffeec7f8';

@ProviderFor(EducationViewModel)
final educationViewModelProvider = EducationViewModelProvider._();

final class EducationViewModelProvider
    extends $AsyncNotifierProvider<EducationViewModel, EducationState> {
  EducationViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'educationViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$educationViewModelHash();

  @$internal
  @override
  EducationViewModel create() => EducationViewModel();
}

String _$educationViewModelHash() =>
    r'6c89f6aca667aa29759a7b7eed3cc3e2c6e3ec3c';

abstract class _$EducationViewModel extends $AsyncNotifier<EducationState> {
  FutureOr<EducationState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<EducationState>, EducationState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<EducationState>, EducationState>,
              AsyncValue<EducationState>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
