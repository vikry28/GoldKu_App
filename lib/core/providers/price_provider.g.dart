// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'price_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider for real-time gold price (XAU/USD)
/// Automatically updates every 1 minute

@ProviderFor(LiveGoldPrice)
final liveGoldPriceProvider = LiveGoldPriceProvider._();

/// Provider for real-time gold price (XAU/USD)
/// Automatically updates every 1 minute
final class LiveGoldPriceProvider
    extends $AsyncNotifierProvider<LiveGoldPrice, double> {
  /// Provider for real-time gold price (XAU/USD)
  /// Automatically updates every 1 minute
  LiveGoldPriceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'liveGoldPriceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$liveGoldPriceHash();

  @$internal
  @override
  LiveGoldPrice create() => LiveGoldPrice();
}

String _$liveGoldPriceHash() => r'c21ac3ff6fdc557e1025d965aa84825a1ddd8437';

/// Provider for real-time gold price (XAU/USD)
/// Automatically updates every 1 minute

abstract class _$LiveGoldPrice extends $AsyncNotifier<double> {
  FutureOr<double> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<double>, double>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<double>, double>,
              AsyncValue<double>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Provider for gold price per gram in user's currency

@ProviderFor(goldPricePerGram)
final goldPricePerGramProvider = GoldPricePerGramFamily._();

/// Provider for gold price per gram in user's currency

final class GoldPricePerGramProvider
    extends $FunctionalProvider<AsyncValue<double>, double, FutureOr<double>>
    with $FutureModifier<double>, $FutureProvider<double> {
  /// Provider for gold price per gram in user's currency
  GoldPricePerGramProvider._({
    required GoldPricePerGramFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'goldPricePerGramProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$goldPricePerGramHash();

  @override
  String toString() {
    return r'goldPricePerGramProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<double> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<double> create(Ref ref) {
    final argument = this.argument as String;
    return goldPricePerGram(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is GoldPricePerGramProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$goldPricePerGramHash() => r'e4293fa1a98d6d353dc4afa9cc35c2dc25d4f069';

/// Provider for gold price per gram in user's currency

final class GoldPricePerGramFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<double>, String> {
  GoldPricePerGramFamily._()
    : super(
        retry: null,
        name: r'goldPricePerGramProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Provider for gold price per gram in user's currency

  GoldPricePerGramProvider call(String currency) =>
      GoldPricePerGramProvider._(argument: currency, from: this);

  @override
  String toString() => r'goldPricePerGramProvider';
}
