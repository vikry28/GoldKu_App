// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'portfolio_ai_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PortfolioAiViewModel)
final portfolioAiViewModelProvider = PortfolioAiViewModelFamily._();

final class PortfolioAiViewModelProvider
    extends $AsyncNotifierProvider<PortfolioAiViewModel, AiInsight> {
  PortfolioAiViewModelProvider._({
    required PortfolioAiViewModelFamily super.from,
    required ({double currentPrice, double avgBuyPrice, double totalGrams})
    super.argument,
  }) : super(
         retry: null,
         name: r'portfolioAiViewModelProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$portfolioAiViewModelHash();

  @override
  String toString() {
    return r'portfolioAiViewModelProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  PortfolioAiViewModel create() => PortfolioAiViewModel();

  @override
  bool operator ==(Object other) {
    return other is PortfolioAiViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$portfolioAiViewModelHash() =>
    r'05f4f6ac8ffe08341393bdaeddaba5087490b637';

final class PortfolioAiViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          PortfolioAiViewModel,
          AsyncValue<AiInsight>,
          AiInsight,
          FutureOr<AiInsight>,
          ({double currentPrice, double avgBuyPrice, double totalGrams})
        > {
  PortfolioAiViewModelFamily._()
    : super(
        retry: null,
        name: r'portfolioAiViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  PortfolioAiViewModelProvider call({
    required double currentPrice,
    required double avgBuyPrice,
    required double totalGrams,
  }) => PortfolioAiViewModelProvider._(
    argument: (
      currentPrice: currentPrice,
      avgBuyPrice: avgBuyPrice,
      totalGrams: totalGrams,
    ),
    from: this,
  );

  @override
  String toString() => r'portfolioAiViewModelProvider';
}

abstract class _$PortfolioAiViewModel extends $AsyncNotifier<AiInsight> {
  late final _$args =
      ref.$arg
          as ({double currentPrice, double avgBuyPrice, double totalGrams});
  double get currentPrice => _$args.currentPrice;
  double get avgBuyPrice => _$args.avgBuyPrice;
  double get totalGrams => _$args.totalGrams;

  FutureOr<AiInsight> build({
    required double currentPrice,
    required double avgBuyPrice,
    required double totalGrams,
  });
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<AiInsight>, AiInsight>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AiInsight>, AiInsight>,
              AsyncValue<AiInsight>,
              Object?,
              Object?
            >;
    return element.handleCreate(
      ref,
      () => build(
        currentPrice: _$args.currentPrice,
        avgBuyPrice: _$args.avgBuyPrice,
        totalGrams: _$args.totalGrams,
      ),
    );
  }
}
