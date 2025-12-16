import '../common/money.dart';

class PassengerTypeQuantity {
  final String code;
  final int quantity;
  
  PassengerTypeQuantity({
    required this.code,
    required this.quantity,
  });
  
  factory PassengerTypeQuantity.fromJson(Map<String, dynamic> json) {
    return PassengerTypeQuantity(
      code: json['code']?.toString() ?? '',
      quantity: json['quantity'] ?? 0,
    );
  }
}

class PassengerFare {
  final Money baseFare;
  final Money tax;
  final Money totalFare;
  final Money? adminFee;
  final Money? voidFee;
  final Money? refundFee;
  final Money totalFareSource;
  
  PassengerFare({
    required this.baseFare,
    required this.tax,
    required this.totalFare,
    this.adminFee,
    this.voidFee,
    this.refundFee,
    required this.totalFareSource,
  });
  
  factory PassengerFare.fromJson(Map<String, dynamic> json) {
    return PassengerFare(
      baseFare: Money.fromJson(json['baseFare'] ?? {}),
      tax: Money.fromJson(json['tax'] ?? {}),
      totalFare: Money.fromJson(json['totalFare'] ?? {}),
      adminFee: json['adminFee'] != null ? Money.fromJson(json['adminFee']) : null,
      voidFee: json['voidFee'] != null ? Money.fromJson(json['voidFee']) : null,
      refundFee: json['refundFee'] != null ? Money.fromJson(json['refundFee']) : null,
      totalFareSource: Money.fromJson(json['totalFareSource'] ?? {}),
    );
  }
}

class FareBreakdown {
  final PassengerFare passengerFare;
  final PassengerTypeQuantity passengerTypeQuantity;
  
  FareBreakdown({
    required this.passengerFare,
    required this.passengerTypeQuantity,
  });
  
  factory FareBreakdown.fromJson(Map<String, dynamic> json) {
    return FareBreakdown(
      passengerFare: PassengerFare.fromJson(json['passengerFare'] ?? {}),
      passengerTypeQuantity: PassengerTypeQuantity.fromJson(json['passengerTypeQuantity'] ?? {}),
    );
  }
  
  String get passengerType {
    switch (passengerTypeQuantity.code) {
      case 'ADT':
        return 'Adult';
      case 'CHD':
        return 'Child';
      case 'INF':
        return 'Infant';
      default:
        return passengerTypeQuantity.code;
    }
  }
}

