import 'passenger.dart';

class BookingRequest {
  final String fareSourceCode;
  final List<Passenger> passengers;
  final String contactEmail;
  final String contactPhone;
  final String paymentMode; // CASH, CREDIT_CARD, etc.
  
  BookingRequest({
    required this.fareSourceCode,
    required this.passengers,
    required this.contactEmail,
    required this.contactPhone,
    this.paymentMode = 'CASH',
  });
  
  Map<String, dynamic> toJson() {
    return {
      'fareSourceCode': fareSourceCode,
      'passengers': passengers.map((p) => p.toJson()).toList(),
      'contactEmail': contactEmail,
      'contactPhone': contactPhone,
      'paymentMode': paymentMode,
    };
  }
}

class BookingResponse {
  final bool success;
  final String? pnr;
  final String? bookingReference;
  final String? message;
  final List<String>? errors;
  final Map<String, dynamic>? bookingDetails;
  
  BookingResponse({
    required this.success,
    this.pnr,
    this.bookingReference,
    this.message,
    this.errors,
    this.bookingDetails,
  });
  
  factory BookingResponse.fromJson(Map<String, dynamic> json) {
    return BookingResponse(
      success: json['success'] ?? false,
      pnr: json['pnr']?.toString(),
      bookingReference: json['bookingReference']?.toString() ?? json['reference']?.toString(),
      message: json['message']?.toString(),
      errors: (json['errors'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      bookingDetails: json['bookingDetails'] as Map<String, dynamic>?,
    );
  }
  
  bool get isSuccess => success && pnr != null;
}

class Booking {
  final String pnr;
  final String bookingReference;
  final DateTime bookingDate;
  final String status; // CONFIRMED, PENDING, CANCELLED
  final List<Passenger> passengers;
  final Map<String, dynamic> flightDetails;
  final double totalAmount;
  final String currency;
  
  Booking({
    required this.pnr,
    required this.bookingReference,
    required this.bookingDate,
    required this.status,
    required this.passengers,
    required this.flightDetails,
    required this.totalAmount,
    required this.currency,
  });
  
  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      pnr: json['pnr']?.toString() ?? '',
      bookingReference: json['bookingReference']?.toString() ?? '',
      bookingDate: DateTime.tryParse(json['bookingDate']?.toString() ?? '') ?? DateTime.now(),
      status: json['status']?.toString() ?? 'PENDING',
      passengers: (json['passengers'] as List<dynamic>?)
              ?.map((p) => Passenger.fromJson(p as Map<String, dynamic>))
              .toList() ??
          [],
      flightDetails: json['flightDetails'] as Map<String, dynamic>? ?? {},
      totalAmount: (json['totalAmount'] ?? 0).toDouble(),
      currency: json['currency']?.toString() ?? 'DZD',
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'pnr': pnr,
      'bookingReference': bookingReference,
      'bookingDate': bookingDate.toIso8601String(),
      'status': status,
      'passengers': passengers.map((p) => p.toJson()).toList(),
      'flightDetails': flightDetails,
      'totalAmount': totalAmount,
      'currency': currency,
    };
  }
  
  bool get isConfirmed => status == 'CONFIRMED';
  bool get isCancelled => status == 'CANCELLED';
}

