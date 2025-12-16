import 'flight.dart';
import 'flight_segment.dart';
import '../common/money.dart';
import 'fare_breakdown.dart';

class MultiDestinationItinerary {
  final String id;
  final String fareSourceCode;
  final double totalAmount;
  final String currency;
  final FareDetails totalFare;
  final List<Flight> segments;

  MultiDestinationItinerary({
    required this.id,
    required this.fareSourceCode,
    required this.totalAmount,
    required this.currency,
    required this.totalFare,
    required this.segments,
  });

  factory MultiDestinationItinerary.fromFlight(Flight flight) {
    return MultiDestinationItinerary(
      id: flight.idGds.toString(),
      fareSourceCode: flight.fareSourceCode,
      totalAmount: flight.price.value,
      currency: flight.price.currencyCode,
      totalFare: FareDetails(
        baseFare: flight.ptcFareBreakdowns.isNotEmpty 
            ? double.tryParse(flight.ptcFareBreakdowns.first.passengerFare.baseFare.amount ?? '0') ?? 0
            : 0,
        taxes: flight.ptcFareBreakdowns.isNotEmpty 
            ? double.tryParse(flight.ptcFareBreakdowns.first.passengerFare.tax.amount ?? '0') ?? 0
            : 0,
      ),
      segments: [flight], // In a real multi-city response, this might need parsing differently
    );
  }
}

class FareDetails {
  final double baseFare;
  final double taxes;

  FareDetails({required this.baseFare, required this.taxes});
}

