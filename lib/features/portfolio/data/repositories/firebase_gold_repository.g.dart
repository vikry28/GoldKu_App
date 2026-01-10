// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'firebase_gold_repository.dart';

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
