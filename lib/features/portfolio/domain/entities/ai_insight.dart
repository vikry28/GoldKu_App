class AiInsight {
  final String recommendation; // 'Buy', 'Sell', 'Hold'
  final double confidenceScore; // 0.0 - 1.0
  final String reasoning;
  final String trendAnalysis;
  final double predictionPrice;

  AiInsight({
    required this.recommendation,
    required this.confidenceScore,
    required this.reasoning,
    required this.trendAnalysis,
    required this.predictionPrice,
  });
}
