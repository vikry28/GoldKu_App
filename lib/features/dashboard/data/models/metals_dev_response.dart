class MetalsDevResponse {
  final String status;
  final String currency;
  final String unit;
  final Map<String, double> metals;
  final Map<String, double> currencies; // For currency rates if available

  MetalsDevResponse({
    required this.status,
    required this.currency,
    required this.unit,
    required this.metals,
    this.currencies = const {},
  });

  factory MetalsDevResponse.fromJson(Map<String, dynamic> json) {
    final metalsData = json['metals'] as Map<String, dynamic>? ?? {};
    final currenciesData = json['currencies'] as Map<String, dynamic>? ?? {};

    return MetalsDevResponse(
      status: json['status'] as String? ?? 'unknown',
      currency: json['currency'] as String? ?? 'USD',
      unit: json['unit'] as String? ?? 'toz',
      metals: metalsData.map((k, v) => MapEntry(k, (v as num).toDouble())),
      currencies: currenciesData.map(
        (k, v) => MapEntry(k, (v as num).toDouble()),
      ),
    );
  }
}
