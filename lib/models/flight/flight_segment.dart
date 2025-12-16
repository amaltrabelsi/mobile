class FlightSegment {
  final String arrivalAirportLocation;
  final String arrivalAirportLocationCode;
  final String arrivalDate;
  final String arrivalTime;
  final String departureAirportLocationCode;
  final String departureAirportLocation;
  final String departureTime;
  final String departureDate;
  final String totalTime;
  final List<List<String>> airlineCodes;
  final String nbStop;
  final String seat;
  final String baggage;
  final String equipment;
  final String? stopoverTime;
  final List<String> equipments;
  final List<String> baggages;
  final String cabin;
  
  FlightSegment({
    required this.arrivalAirportLocation,
    required this.arrivalAirportLocationCode,
    required this.arrivalDate,
    required this.arrivalTime,
    required this.departureAirportLocationCode,
    required this.departureAirportLocation,
    required this.departureTime,
    required this.departureDate,
    required this.totalTime,
    required this.airlineCodes,
    required this.nbStop,
    required this.seat,
    required this.baggage,
    required this.equipment,
    this.stopoverTime,
    required this.equipments,
    required this.baggages,
    required this.cabin,
  });
  
  factory FlightSegment.fromJson(Map<String, dynamic> json) {
    return FlightSegment(
      arrivalAirportLocation: json['arrivalAirportLocation']?.toString() ?? '',
      arrivalAirportLocationCode: json['arrivalAirportLocationCode']?.toString() ?? '',
      arrivalDate: json['arrivalDate']?.toString() ?? '',
      arrivalTime: json['arrivalTime']?.toString() ?? '',
      departureAirportLocationCode: json['departureAirportLocationCode']?.toString() ?? '',
      departureAirportLocation: json['departureAirportLocation']?.toString() ?? '',
      departureTime: json['departureTime']?.toString() ?? '',
      departureDate: json['departureDate']?.toString() ?? '',
      totalTime: json['totalTime']?.toString() ?? '',
      airlineCodes: (json['airlineCodes'] as List<dynamic>?)
              ?.map((e) => (e as List<dynamic>).map((s) => s.toString()).toList())
              .toList() ??
          [],
      nbStop: json['nbStop']?.toString() ?? '',
      seat: json['seat']?.toString() ?? '',
      baggage: json['baggage']?.toString() ?? '',
      equipment: json['equipment']?.toString() ?? '',
      stopoverTime: json['stopoverTime']?.toString(),
      equipments: (json['equipments'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      baggages: (json['baggages'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      cabin: json['cabin']?.toString() ?? '',
    );
  }
  
  String get airlineCode {
    // Try to get code from flight number first if available (e.g. "AF 123" -> "AF")
    if (airlineCodes.isNotEmpty && airlineCodes[0].length > 1) {
      final flightNum = airlineCodes[0][1];
      final parts = flightNum.split(' ');
      if (parts.isNotEmpty && parts[0].length == 2) {
        return parts[0];
      }
    }
    
    // Fallback to first element if it looks like a code
    if (airlineCodes.isNotEmpty && airlineCodes[0].isNotEmpty) {
      final code = airlineCodes[0][0];
      if (code.length <= 3) return code;
    }
    
    return '';
  }
  
  String get flightNumber {
    if (airlineCodes.isNotEmpty && airlineCodes[0].length > 1) {
      return airlineCodes[0][1];
    }
    return '';
  }
  
  String get airlineName {
    if (airlineCodes.isNotEmpty && airlineCodes[0].length > 1) {
      final parts = airlineCodes[0][1].split(' ');
      if (parts.length > 1) {
        // If we have "AF 123 Air France", extract "Air France"
        // This depends on the exact format of the string
        // For now, let's return the code if name isn't clearly available
        // or rely on the AirlineLogo widget to resolve the name from the code
        return ''; 
      }
    }
    return '';
  }
  
  bool get isDirect => nbStop == 'Direct' || nbStop == '0';
}

