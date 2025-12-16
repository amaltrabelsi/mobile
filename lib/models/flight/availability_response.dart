import 'availability_flight_details_response.dart';

class AvailabilityResponse {
  final List<SingleCityPair> singleCityPair;
  final int idGds;
  final String fareSourceCode;
  final Session? session;
  final PricedItinerary? pricedItinerary;
  final bool success;
  final List<ApiError>? errors;
  // Add potentially missing root fields if needed in future, but log shows them separate usually.

  AvailabilityResponse({
    required this.singleCityPair,
    required this.idGds,
    required this.fareSourceCode,
    this.session,
    this.pricedItinerary,
    required this.success,
    this.errors,
  });

  factory AvailabilityResponse.fromJson(Map<String, dynamic> json) {
    return AvailabilityResponse(
      singleCityPair: (json['singleCityPair'] as List<dynamic>?)
              ?.map((e) => SingleCityPair.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      idGds: json['idGds'] ?? 0,
      fareSourceCode: json['fareSourceCode']?.toString() ?? '',
      session: json['session'] != null ? Session.fromJson(json['session'] as Map<String, dynamic>) : null,
      pricedItinerary: json['pricedItinerary'] != null 
          ? PricedItinerary.fromJson(json['pricedItinerary'] as Map<String, dynamic>) 
          : null,
      success: json['success'] ?? false,
      errors: (json['errors'] as List<dynamic>?)
          ?.map((e) => ApiError.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class SingleCityPair {
  final List<FlightInfosList> flightInfosList;

  SingleCityPair({required this.flightInfosList});

  factory SingleCityPair.fromJson(Map<String, dynamic> json) {
    return SingleCityPair(
      flightInfosList: (json['flightInfosList'] as List<dynamic>?)
              ?.map((e) => FlightInfosList.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

class FlightInfosList {
  final AvailabilitySegment segment;
  final List<String> classes;
  final String selectedClass;
  final List<String> cabinClassList;
  final String selectedCabinClass;

  FlightInfosList({
    required this.segment,
    required this.classes,
    required this.selectedClass,
    required this.cabinClassList,
    required this.selectedCabinClass,
  });

  factory FlightInfosList.fromJson(Map<String, dynamic> json) {
    return FlightInfosList(
      segment: AvailabilitySegment.fromJson(json['segment'] ?? <String, dynamic>{}),
      classes: (json['classes'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      selectedClass: json['selectedClass']?.toString() ?? '',
      cabinClassList: (json['cabinClassList'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      selectedCabinClass: json['selectedCabinClass']?.toString() ?? '',
    );
  }
}

class AvailabilitySegment {
  final String arrivalAirportLocation;
  final String arrivalAirportLocationCode;
  final String arrivalDateTime;
  final String arrivalDateModel; // Added
  final String arrivalTimeModel; // Added
  final String departureAirportLocationCode;
  final String departureAirportLocation;
  final String departureDateTime;
  final String departureDateModel; // Added
  final String departureTimeModel; // Added
  final String flightNumber;
  final String fligthDuration;
  final String marketingAirlineCode;
  final String marketingAirline;
  final SeatsRemaining seatsRemaining; // Keep non-nullable but handle null in fromJson
  final String equipment;
  final String airlineReservationCode;
  final String cabinClassText;
  final String cabinClassCode; // Added
  final OperatingAirline? operatingAirline; // Added
  final int? stopQuantity; // Added
  final String? airlinePnr; // Added
  final String? baggage; // Added
  final bool? isReturn; // Added
  final bool? isStop; // Added
  final String? seat; // Added
  final String? tripType; // Added
  final bool? eticket; // Added
  final String? marriageGroup; // Added
  final String? mealCode; // Added

  AvailabilitySegment({
    required this.arrivalAirportLocation,
    required this.arrivalAirportLocationCode,
    required this.arrivalDateTime,
    this.arrivalDateModel = '',
    this.arrivalTimeModel = '',
    required this.departureAirportLocationCode,
    required this.departureAirportLocation,
    required this.departureDateTime,
    this.departureDateModel = '',
    this.departureTimeModel = '',
    required this.flightNumber,
    required this.fligthDuration,
    required this.marketingAirlineCode,
    required this.marketingAirline,
    required this.seatsRemaining,
    required this.equipment,
    required this.airlineReservationCode,
    required this.cabinClassText,
    this.cabinClassCode = '',
    this.operatingAirline,
    this.stopQuantity,
    this.airlinePnr,
    this.baggage,
    this.isReturn,
    this.isStop,
    this.seat,
    this.tripType,
    this.eticket,
    this.marriageGroup,
    this.mealCode,
  });

  factory AvailabilitySegment.fromJson(Map<String, dynamic> json) {
    return AvailabilitySegment(
      arrivalAirportLocation: json['arrivalAirportLocation']?.toString() ?? '',
      arrivalAirportLocationCode: json['arrivalAirportLocationCode']?.toString() ?? '',
      arrivalDateTime: json['arrivalDateTime']?.toString() ?? '',
      arrivalDateModel: json['arrivalDateModel']?.toString() ?? '',
      arrivalTimeModel: json['arrivalTimeModel']?.toString() ?? '',
      departureAirportLocationCode: json['departureAirportLocationCode']?.toString() ?? '',
      departureAirportLocation: json['departureAirportLocation']?.toString() ?? '',
      departureDateTime: json['departureDateTime']?.toString() ?? '',
      departureDateModel: json['departureDateModel']?.toString() ?? '',
      departureTimeModel: json['departureTimeModel']?.toString() ?? '',
      flightNumber: json['flightNumber']?.toString() ?? '',
      fligthDuration: json['flightDuration']?.toString() ?? json['fligthDuration']?.toString() ?? '',
      marketingAirlineCode: json['marketingAirlineCode']?.toString() ?? '',
      marketingAirline: json['marketingAirline']?.toString() ?? '',
      seatsRemaining: SeatsRemaining.fromJson(json['seatsRemaining'] != null ? json['seatsRemaining'] as Map<String, dynamic> : <String, dynamic>{}),
      equipment: json['equipment']?.toString() ?? '',
      airlineReservationCode: json['airlineReservationCode']?.toString() ?? '',
      cabinClassText: json['cabinClassText']?.toString() ?? '',
      cabinClassCode: json['cabinClassCode']?.toString() ?? '',
      operatingAirline: json['operatingAirline'] != null ? OperatingAirline.fromJson(json['operatingAirline'] as Map<String, dynamic>) : null,
      stopQuantity: json['stopQuantity'] is int ? json['stopQuantity'] : int.tryParse(json['stopQuantity']?.toString() ?? ''),
      airlinePnr: json['airlinePnr']?.toString(),
      baggage: json['baggage']?.toString(),
      isReturn: json['isReturn'],
      isStop: json['isStop'],
      seat: json['seat']?.toString(),
      tripType: json['tripType']?.toString(),
      eticket: json['eticket'],
      marriageGroup: json['marriageGroup']?.toString(),
      mealCode: json['mealCode']?.toString(),
    );
  }
}

class OperatingAirline {
  final String code;
  final String equipment;
  final String flightNumber;
  final String? name;

  OperatingAirline({
    required this.code,
    required this.equipment,
    required this.flightNumber,
    this.name,
  });

  factory OperatingAirline.fromJson(Map<String, dynamic> json) {
    return OperatingAirline(
      code: json['code']?.toString() ?? '',
      equipment: json['equipment']?.toString() ?? '',
      flightNumber: json['flightNumber']?.toString() ?? '',
      name: json['name']?.toString(),
    );
  }
}

class SeatsRemaining {
  final bool belowMinimum;
  final int number;

  SeatsRemaining({required this.belowMinimum, required this.number});

  factory SeatsRemaining.fromJson(Map<String, dynamic> json) {
    return SeatsRemaining(
      belowMinimum: json['belowMinimum'] ?? false,
      number: json['number'] ?? 0,
    );
  }
}

class Session {
  final String sessionId;
  final String sequenceNumber;
  final String securityToken;
  final String transactionStatusCode;

  Session({
    required this.sessionId,
    required this.sequenceNumber,
    required this.securityToken,
    required this.transactionStatusCode,
  });

  factory Session.fromJson(Map<String, dynamic> json) {
    return Session(
      sessionId: json['sessionId']?.toString() ?? '',
      sequenceNumber: json['sequenceNumber']?.toString() ?? '',
      securityToken: json['securityToken']?.toString() ?? '',
      transactionStatusCode: json['transactionStatusCode']?.toString() ?? '',
    );
  }
}

class ApiError {
  final String code;
  final String message;
  final bool success;

  ApiError({required this.code, required this.message, required this.success});

  factory ApiError.fromJson(Map<String, dynamic> json) {
    return ApiError(
      code: json['code']?.toString() ?? '',
      message: json['message']?.toString() ?? '',
      success: json['success'] ?? false,
    );
  }
}

