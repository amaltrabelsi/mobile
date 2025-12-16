import 'flight_segment.dart';
import 'fare_breakdown.dart';
import '../common/money.dart';

class Flight {
  final List<Money> totalFare;
  final List<FlightSegment> originDestinationOptions;
  final String soldeBlock;
  final String fareSourceCode;
  final String gds;
  final int idGds;
  final String refund;
  final String fareType;
  final String officeId;
  final String modeReg;
  final String? gdsTimeZone;
  final String? gdsNotification;
  final String? gdsDisplayNotif;
  final bool baggageAllowance;
  final List<FareBreakdown> ptcFareBreakdowns;
  final String message;
  final String gdsCountry;
  final bool isNegoFare;
  
  Flight({
    required this.totalFare,
    required this.originDestinationOptions,
    required this.soldeBlock,
    required this.fareSourceCode,
    required this.gds,
    required this.idGds,
    required this.refund,
    required this.fareType,
    required this.officeId,
    required this.modeReg,
    this.gdsTimeZone,
    this.gdsNotification,
    this.gdsDisplayNotif,
    required this.baggageAllowance,
    required this.ptcFareBreakdowns,
    required this.message,
    required this.gdsCountry,
    required this.isNegoFare,
  });
  
  factory Flight.fromJson(Map<String, dynamic> json) {
    return Flight(
      totalFare: (json['totalFare'] as List<dynamic>?)
              ?.map((e) => Money.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      originDestinationOptions: (json['originDestinationOptions'] as List<dynamic>?)
              ?.map((e) => FlightSegment.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      soldeBlock: json['soldeBlock']?.toString() ?? '',
      fareSourceCode: json['fareSourceCode']?.toString() ?? '',
      gds: json['gds']?.toString() ?? '',
      idGds: json['idGds'] ?? 0,
      refund: json['refund']?.toString() ?? '',
      fareType: json['fareType']?.toString() ?? '',
      officeId: json['officeId']?.toString() ?? '',
      modeReg: json['modeReg']?.toString() ?? '',
      gdsTimeZone: json['gdsTimeZone']?.toString(),
      gdsNotification: json['gdsNotification']?.toString(),
      gdsDisplayNotif: json['gdsDisplayNotif']?.toString(),
      baggageAllowance: json['baggageAllowance'] ?? false,
      ptcFareBreakdowns: (json['ptcFareBreakdowns'] as List<dynamic>?)
              ?.map((e) => FareBreakdown.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      message: json['message']?.toString() ?? '',
      gdsCountry: json['gdsCountry']?.toString() ?? '',
      isNegoFare: json['isNegoFare'] ?? false,
    );
  }
  
  Money get price => totalFare.isNotEmpty ? totalFare[0] : Money(amount: '0', currencyCode: 'DZD');
  
  bool get isRefundable => refund != '70';
  
  bool get canBook => soldeBlock == 'vert';
  
  int get numberOfStops {
    if (originDestinationOptions.isEmpty) return 0;
    return originDestinationOptions.first.isDirect ? 0 : 1;
  }
  
  String get departureCity {
    if (originDestinationOptions.isEmpty) return '';
    return originDestinationOptions.first.departureAirportLocation;
  }
  
  String get arrivalCity {
    if (originDestinationOptions.isEmpty) return '';
    return originDestinationOptions.last.arrivalAirportLocation;
  }
  
  String get airline {
    if (originDestinationOptions.isEmpty) return '';
    final name = originDestinationOptions.first.airlineName;
    if (name.isNotEmpty) return name;
    return originDestinationOptions.first.airlineCode;
  }
}

