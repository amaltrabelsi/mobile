class BaggageInfo {
  final String arrival;
  final String baggage;
  final String departure;
  final String flightNo;
  final String airline;
  
  BaggageInfo({
    required this.arrival,
    required this.baggage,
    required this.departure,
    required this.flightNo,
    required this.airline,
  });
  
  factory BaggageInfo.fromJson(Map<String, dynamic> json) {
    return BaggageInfo(
      arrival: json['arrival']?.toString() ?? '',
      baggage: json['baggage']?.toString() ?? '',
      departure: json['departure']?.toString() ?? '',
      flightNo: json['flightNo']?.toString() ?? '',
      airline: json['aireline']?.toString() ?? json['airline']?.toString() ?? '',
    );
  }
}

class RuleDetail {
  final String category;
  final String rules;
  
  RuleDetail({
    required this.category,
    required this.rules,
  });
  
  factory RuleDetail.fromJson(Map<String, dynamic> json) {
    return RuleDetail(
      category: json['category']?.toString() ?? '',
      rules: json['rules']?.toString() ?? '',
    );
  }
}

class FareRule {
  final String airline;
  final String cityPair;
  final String fareBasis;
  final List<RuleDetail> ruleDetails;
  
  FareRule({
    required this.airline,
    required this.cityPair,
    required this.fareBasis,
    required this.ruleDetails,
  });
  
  factory FareRule.fromJson(Map<String, dynamic> json) {
    return FareRule(
      airline: json['airline']?.toString() ?? '',
      cityPair: json['cityPair']?.toString() ?? '',
      fareBasis: json['fareBasis']?.toString() ?? '',
      ruleDetails: (json['ruleDetails'] as List<dynamic>?)
              ?.map((e) => RuleDetail.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

class FareRulesResponse {
  final List<BaggageInfo> baggageInfos;
  final List<FareRule> fareRules;
  final bool success;
  
  FareRulesResponse({
    required this.baggageInfos,
    required this.fareRules,
    required this.success,
  });
  
  factory FareRulesResponse.fromJson(Map<String, dynamic> json) {
    return FareRulesResponse(
      baggageInfos: (json['baggageInfos'] as List<dynamic>?)
              ?.map((e) => BaggageInfo.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      fareRules: (json['fareRules'] as List<dynamic>?)
              ?.map((e) => FareRule.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      success: json['success'] ?? false,
    );
  }
}

