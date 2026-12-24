// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'education_action_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(watchIsLiked)
final watchIsLikedProvider = WatchIsLikedFamily._();

final class WatchIsLikedProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, Stream<bool>>
    with $FutureModifier<bool>, $StreamProvider<bool> {
  WatchIsLikedProvider._({
    required WatchIsLikedFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'watchIsLikedProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$watchIsLikedHash();

  @override
  String toString() {
    return r'watchIsLikedProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<bool> create(Ref ref) {
    final argument = this.argument as String;
    return watchIsLiked(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is WatchIsLikedProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$watchIsLikedHash() => r'fb69f96a098d85ed12cb7cbbb738ffc55be1493b';

final class WatchIsLikedFamily extends $Family
    with $FunctionalFamilyOverride<Stream<bool>, String> {
  WatchIsLikedFamily._()
    : super(
        retry: null,
        name: r'watchIsLikedProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  WatchIsLikedProvider call(String articleId) =>
      WatchIsLikedProvider._(argument: articleId, from: this);

  @override
  String toString() => r'watchIsLikedProvider';
}

@ProviderFor(watchIsSaved)
final watchIsSavedProvider = WatchIsSavedFamily._();

final class WatchIsSavedProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, Stream<bool>>
    with $FutureModifier<bool>, $StreamProvider<bool> {
  WatchIsSavedProvider._({
    required WatchIsSavedFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'watchIsSavedProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$watchIsSavedHash();

  @override
  String toString() {
    return r'watchIsSavedProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<bool> create(Ref ref) {
    final argument = this.argument as String;
    return watchIsSaved(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is WatchIsSavedProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$watchIsSavedHash() => r'5bdc387b1c95239616cf3a55f318bea71b94a91f';

final class WatchIsSavedFamily extends $Family
    with $FunctionalFamilyOverride<Stream<bool>, String> {
  WatchIsSavedFamily._()
    : super(
        retry: null,
        name: r'watchIsSavedProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  WatchIsSavedProvider call(String articleId) =>
      WatchIsSavedProvider._(argument: articleId, from: this);

  @override
  String toString() => r'watchIsSavedProvider';
}

@ProviderFor(EducationActionViewModel)
final educationActionViewModelProvider = EducationActionViewModelFamily._();

final class EducationActionViewModelProvider
    extends
        $NotifierProvider<
          EducationActionViewModel,
          AsyncValue<Map<String, bool>>
        > {
  EducationActionViewModelProvider._({
    required EducationActionViewModelFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'educationActionViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$educationActionViewModelHash();

  @override
  String toString() {
    return r'educationActionViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  EducationActionViewModel create() => EducationActionViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<Map<String, bool>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<Map<String, bool>>>(
        value,
      ),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is EducationActionViewModelProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$educationActionViewModelHash() =>
    r'51f5adf96a192ef4b368d8b73d497d08836c5c56';

final class EducationActionViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          EducationActionViewModel,
          AsyncValue<Map<String, bool>>,
          AsyncValue<Map<String, bool>>,
          AsyncValue<Map<String, bool>>,
          String
        > {
  EducationActionViewModelFamily._()
    : super(
        retry: null,
        name: r'educationActionViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  EducationActionViewModelProvider call(String articleId) =>
      EducationActionViewModelProvider._(argument: articleId, from: this);

  @override
  String toString() => r'educationActionViewModelProvider';
}

abstract class _$EducationActionViewModel
    extends $Notifier<AsyncValue<Map<String, bool>>> {
  late final _$args = ref.$arg as String;
  String get articleId => _$args;

  AsyncValue<Map<String, bool>> build(String articleId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<Map<String, bool>>,
              AsyncValue<Map<String, bool>>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<Map<String, bool>>,
                AsyncValue<Map<String, bool>>
              >,
              AsyncValue<Map<String, bool>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
