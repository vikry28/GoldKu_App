// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(goldInvestmentStream)
final goldInvestmentStreamProvider = GoldInvestmentStreamProvider._();

final class GoldInvestmentStreamProvider
    extends
        $FunctionalProvider<
          AsyncValue<GoldInvestment>,
          GoldInvestment,
          Stream<GoldInvestment>
        >
    with $FutureModifier<GoldInvestment>, $StreamProvider<GoldInvestment> {
  GoldInvestmentStreamProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'goldInvestmentStreamProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$goldInvestmentStreamHash();

  @$internal
  @override
  $StreamProviderElement<GoldInvestment> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<GoldInvestment> create(Ref ref) {
    return goldInvestmentStream(ref);
  }
}

String _$goldInvestmentStreamHash() =>
    r'79bb470a183794b54a67a4604ce50f232e291333';
