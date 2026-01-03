// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'splash_repository_impl.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(splashRepository)
final splashRepositoryProvider = SplashRepositoryProvider._();

final class SplashRepositoryProvider
    extends
        $FunctionalProvider<
          SplashRepository,
          SplashRepository,
          SplashRepository
        >
    with $Provider<SplashRepository> {
  SplashRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'splashRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$splashRepositoryHash();

  @$internal
  @override
  $ProviderElement<SplashRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SplashRepository create(Ref ref) {
    return splashRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SplashRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SplashRepository>(value),
    );
  }
}

String _$splashRepositoryHash() => r'89da06c2948df192ff41ba131dd4008faba9f393';
