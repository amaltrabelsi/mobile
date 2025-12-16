class Money {
  final String amount;
  final String currencyCode;
  final int decimalPlaces;
  
  Money({
    required this.amount,
    required this.currencyCode,
    this.decimalPlaces = 2,
  });
  
  factory Money.fromJson(Map<String, dynamic> json) {
    return Money(
      amount: json['amount']?.toString() ?? '0',
      currencyCode: json['currencyCode']?.toString() ?? '',
      decimalPlaces: json['decimalPlaces'] ?? 2,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'currencyCode': currencyCode,
      'decimalPlaces': decimalPlaces,
    };
  }
  
  double get value => double.tryParse(amount) ?? 0.0;
  
  String get formatted {
    return '$currencyCode ${value.toStringAsFixed(decimalPlaces)}';
  }
  
  @override
  String toString() => formatted;
}

