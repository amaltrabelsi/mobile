import 'flight.dart';
import '../common/api_error.dart';

class SearchResponse {
  final List<Flight>? flights;
  final String gds;
  final List<ApiError>? errors;
  
  SearchResponse({
    this.flights,
    required this.gds,
    this.errors,
  });
  
  factory SearchResponse.fromJson(Map<String, dynamic> json) {
    return SearchResponse(
      flights: (json['pricedItineraryNewModel'] as List<dynamic>?)
          ?.map((e) => Flight.fromJson(e as Map<String, dynamic>))
          .toList(),
      gds: json['gds']?.toString() ?? '',
      errors: (json['errors'] as List<dynamic>?)
          ?.map((e) => ApiError.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
  
  bool get hasErrors => errors != null && errors!.isNotEmpty;
  
  bool get hasFlights => flights != null && flights!.isNotEmpty;
  
  String? get errorMessage {
    if (hasErrors) {
      return errors!.map((e) => e.message).join(', ');
    }
    return null;
  }
}

