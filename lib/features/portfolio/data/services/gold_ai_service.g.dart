// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gold_ai_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(goldAiService)
final goldAiServiceProvider = GoldAiServiceProvider._();

final class GoldAiServiceProvider
    extends $FunctionalProvider<GoldAiService, GoldAiService, GoldAiService>
    with $Provider<GoldAiService> {
  GoldAiServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'goldAiServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$goldAiServiceHash();

  @$internal
  @override
  $ProviderElement<GoldAiService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GoldAiService create(Ref ref) {
    return goldAiService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoldAiService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoldAiService>(value),
    );
  }
}

String _$goldAiServiceHash() => r'8d26efef3c75b910d3e5f48186c42872d80864f1';
