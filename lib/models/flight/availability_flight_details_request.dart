import 'availability_response.dart';

// Availability Flight Details Request
// Used in Step 6 of the workflow after selecting cabin class

class AvailabilityFlightDetailsRequest {
  final List<SingleCityPair> singleCityPair;
  final int idGds;
  final String fareSourceCode;
  final Session session;

  AvailabilityFlightDetailsRequest({
    required this.singleCityPair,
    required this.idGds,
    required this.fareSourceCode,
    required this.session,
  });

  Map<String, dynamic> toJson() {
    return {
      'singleCityPair': singleCityPair.map((e) => _singleCityPairToJson(e)).toList(),
      'idGds': idGds,
      'fareSourceCode': fareSourceCode,
      'session': _sessionToJson(session),
    };
  }

  Map<String, dynamic> _singleCityPairToJson(SingleCityPair pair) {
    return {
      'flightInfosList': pair.flightInfosList.map((e) => _flightInfosListToJson(e)).toList(),
    };
  }

  Map<String, dynamic> _flightInfosListToJson(FlightInfosList info) {
    return {
      'segment': _segmentToJson(info.segment),
      'classes': info.classes,
      'selectedClass': info.selectedClass,
      'cabinClassList': info.cabinClassList,
      'selectedCabinClass': info.selectedCabinClass,
    };
  }
  
  Map<String, dynamic> _sessionToJson(Session s) {
    return {
       'sessionId': s.sessionId,
       'sequenceNumber': s.sequenceNumber,
       'securityToken': s.securityToken,
       'transactionStatusCode': s.transactionStatusCode,
    };
  }

  Map<String, dynamic> _segmentToJson(AvailabilitySegment seg) {
     // Calculate missing fields if needed, but now many are in seg
     String dateModel(String dt) => dt.split('T').first;
     String timeModel(String dt) => dt.split('T').length > 1 ? dt.split('T')[1].substring(0, 5) : '00:00';

     return {
        'arrivalAirportLocation': seg.arrivalAirportLocation,
        'arrivalAirportLocationCode': seg.arrivalAirportLocationCode,
        'arrivalDateTime': seg.arrivalDateTime,
        'arrivalDateModel': seg.arrivalDateModel.isNotEmpty ? seg.arrivalDateModel : dateModel(seg.arrivalDateTime),
        'arrivalTimeModel': seg.arrivalTimeModel.isNotEmpty ? seg.arrivalTimeModel : timeModel(seg.arrivalDateTime),
        
        'departureAirportLocation': seg.departureAirportLocation,
        'departureAirportLocationCode': seg.departureAirportLocationCode,
        'departureDateTime': seg.departureDateTime,
        'departureDateModel': seg.departureDateModel.isNotEmpty ? seg.departureDateModel : dateModel(seg.departureDateTime),
        'departureTimeModel': seg.departureTimeModel.isNotEmpty ? seg.departureTimeModel : timeModel(seg.departureDateTime),

        'flightNumber': seg.flightNumber,
        'marketingAirline': seg.marketingAirline,
        'marketingAirlineCode': seg.marketingAirlineCode,
        'cabinClassText': seg.cabinClassText,
        
        'cabinClassCode': seg.cabinClassCode.isNotEmpty ? seg.cabinClassCode : (seg.cabinClassText.isNotEmpty ? seg.cabinClassText[0] : 'Y'),
        'eticket': seg.eticket ?? true,
        'journeyDuration': 0, // Not in segment usually
        'fligthDuration': seg.fligthDuration,
        
        'equipment': seg.equipment,
        'airlineReservationCode': seg.airlineReservationCode,
        
        'seatsRemaining': {
           'belowMinimum': seg.seatsRemaining.belowMinimum, // Non-nullable in model now
           'number': seg.seatsRemaining.number
        },
        
        'operatingAirline': seg.operatingAirline != null ? {
           'code': seg.operatingAirline!.code,
           'equipment': seg.operatingAirline!.equipment,
           'flightNumber': seg.operatingAirline!.flightNumber,
           'name': seg.operatingAirline!.name,
        } : null,
        
        'stopQuantity': seg.stopQuantity ?? 0,
        'isReturn': seg.isReturn ?? false,
        'isStop': seg.isStop ?? false,
        'stop': seg.isStop ?? false, // 'stop' in json often maps to isStop
        'return': seg.isReturn ?? false, // 'return' maps to isReturn
        
        'airlinePnr': seg.airlinePnr,
        'baggage': seg.baggage,
        'tripType': seg.tripType,
        'marriageGroup': seg.marriageGroup,
        'mealCode': seg.mealCode,
     };
  }
}

