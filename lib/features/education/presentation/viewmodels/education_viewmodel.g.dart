// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'education_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(EducationCategoryNotifier)
final educationCategoryProvider = EducationCategoryNotifierProvider._();

final class EducationCategoryNotifierProvider
    extends $NotifierProvider<EducationCategoryNotifier, EducationCategory> {
  EducationCategoryNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'educationCategoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$educationCategoryNotifierHash();

  @$internal
  @override
  EducationCategoryNotifier create() => EducationCategoryNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EducationCategory value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EducationCategory>(value),
    );
  }
}

String _$educationCategoryNotifierHash() =>
    r'7cf53975a469883a47cc15a0c3cdf15cf8233888';

abstract class _$EducationCategoryNotifier
    extends $Notifier<EducationCategory> {
  EducationCategory build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<EducationCategory, EducationCategory>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<EducationCategory, EducationCategory>,
              EducationCategory,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(EducationSearchNotifier)
final educationSearchProvider = EducationSearchNotifierProvider._();

final class EducationSearchNotifierProvider
    extends $NotifierProvider<EducationSearchNotifier, String> {
  EducationSearchNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'educationSearchProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$educationSearchNotifierHash();

  @$internal
  @override
  EducationSearchNotifier create() => EducationSearchNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$educationSearchNotifierHash() =>
    r'f97227f13a56340d3a35e465ec7a3f4afa3c0f3f';

abstract class _$EducationSearchNotifier extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(educationArticlesStream)
final educationArticlesStreamProvider = EducationArticlesStreamProvider._();

final class EducationArticlesStreamProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<EducationArticle>>,
          List<EducationArticle>,
          Stream<List<EducationArticle>>
        >
    with
        $FutureModifier<List<EducationArticle>>,
        $StreamProvider<List<EducationArticle>> {
  EducationArticlesStreamProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'educationArticlesStreamProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$educationArticlesStreamHash();

  @$internal
  @override
  $StreamProviderElement<List<EducationArticle>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<EducationArticle>> create(Ref ref) {
    return educationArticlesStream(ref);
  }
}

String _$educationArticlesStreamHash() =>
    r'7dab281e18f1932cbf12752a8ad8312a5a5b0c1a';

@ProviderFor(EducationViewModel)
final educationViewModelProvider = EducationViewModelProvider._();

final class EducationViewModelProvider
    extends $NotifierProvider<EducationViewModel, EducationState> {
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

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EducationState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EducationState>(value),
    );
  }
}

String _$educationViewModelHash() =>
    r'133f735783d674965a42d1e8009c6f8fe38ce5a4';

abstract class _$EducationViewModel extends $Notifier<EducationState> {
  EducationState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<EducationState, EducationState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<EducationState, EducationState>,
              EducationState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
