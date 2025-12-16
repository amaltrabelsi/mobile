class FlightDetail {
  final bool success;
  final List<OriginDestinationOption> originDestinationOptions;

  FlightDetail({
    required this.success,
    required this.originDestinationOptions,
  });

  factory FlightDetail.fromJson(Map<String, dynamic> json) {
    return FlightDetail(
      success: json['success'] ?? false,
      originDestinationOptions: (json['originDestinationOptions'] as List<dynamic>?)
              ?.map((e) => OriginDestinationOption.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

class OriginDestinationOption {
  final List<SegmentDetail> segments;

  OriginDestinationOption({required this.segments});

  factory OriginDestinationOption.fromJson(Map<String, dynamic> json) {
    return OriginDestinationOption(
      segments: (json['segments'] as List<dynamic>?)
              ?.map((e) => SegmentDetail.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

class SegmentDetail {
  final String departureAirport;
  final String arrivalAirport;
  final String departureDate;
  final String arrivalDate;
  final String flightDuration;
  final String departureTime;
  final String arrivalTime;
  final String stopOverTime;
  final String flightNum;
  final String airline;
  final String airlineCode;
  final String classCabin;

  SegmentDetail({
    required this.departureAirport,
    required this.arrivalAirport,
    required this.departureDate,
    required this.arrivalDate,
    required this.flightDuration,
    required this.departureTime,
    required this.arrivalTime,
    required this.stopOverTime,
    required this.flightNum,
    required this.airline,
    required this.airlineCode,
    required this.classCabin,
  });

  factory SegmentDetail.fromJson(Map<String, dynamic> json) {
    return SegmentDetail(
      departureAirport: json['departureAireport']?.toString() ?? '',
      arrivalAirport: json['arrivalAireport']?.toString() ?? '',
      departureDate: json['departureDate']?.toString() ?? '',
      arrivalDate: json['arrivalDate']?.toString() ?? '',
      flightDuration: (json['flightDuration']?.toString() ?? json['fligthDuration']?.toString() ?? '').isNotEmpty
          ? (json['flightDuration']?.toString() ?? json['fligthDuration']?.toString() ?? '')
          : (json['journeyDuration'] is int 
              ? '${(json['journeyDuration'] as int) ~/ 60}h ${(json['journeyDuration'] as int) % 60}m' 
              : ''),
      departureTime: json['departureTime']?.toString() ?? '',
      arrivalTime: json['arrivalTime']?.toString() ?? '',
      stopOverTime: json['stopOverTime']?.toString() ?? '',
      flightNum: json['flightNum']?.toString() ?? '',
      airline: json['airline']?.toString() ?? '',
      airlineCode: json['airlineCode']?.toString() ?? '',
      classCabin: json['classCabin']?.toString() ?? 
                  json['cabinClass']?.toString() ?? 
                  json['cabinClassText']?.toString() ??
                  json['cabinClassCode']?.toString() ?? 
                  json['cabin']?.toString() ?? 
                  'Economy', // Default to Economy if absolutely nothing found
    );
  }
}

