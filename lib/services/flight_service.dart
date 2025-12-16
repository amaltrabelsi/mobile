import 'package:dio/dio.dart';
import '../config/api_config.dart';
import '../models/balance/balance_response.dart';
import '../models/flight/search_request.dart';
import '../models/flight/search_response.dart';
import '../models/flight/fare_rules.dart';
import '../models/flight/flight_detail.dart';
import '../models/flight/availability_response.dart';
import '../models/flight/availability_flight_details_request.dart';
import '../models/flight/availability_flight_details_response.dart';
import '../models/flight/reprice_response.dart';
import 'api_service.dart';

class FlightService {
  final ApiService _apiService = ApiService();
  
  /// Check user balance
  Future<BalanceResponse?> checkBalance() async {
    try {
      final response = await _apiService.get(ApiConfig.balance);
      return BalanceResponse.fromJson(response.data);
    } on DioException catch (e) {
      print('Balance check error: ${e.message}');
      return null;
    } catch (e) {
      print('Unexpected error checking balance: $e');
      return null;
    }
  }
  
  /// Search flights
  Future<List<SearchResponse>> searchFlights(SearchRequest request) async {
    try {
      // Build the endpoint with type search
      final endpoint = '${ApiConfig.search}/${request.typeSearch}';
      
      final response = await _apiService.post(
        endpoint,
        data: request.toJson(),
        options: Options(
          headers: ApiConfig.streamHeaders,
        ),
      );
      
      // Parse response - it's an array of SearchResponse objects
      if (response.data is List) {
        return (response.data as List)
            .map((item) => SearchResponse.fromJson(item as Map<String, dynamic>))
            .toList();
      }
      
      return [];
    } on DioException catch (e) {
      print('Search flights error: ${e.message}');
      if (e.response != null) {
        print('Response data: ${e.response?.data}');
      }
      rethrow;
    } catch (e) {
      print('Unexpected error searching flights: $e');
      rethrow;
    }
  }
  
  /// Get flight details
  Future<FlightDetail?> getFlightDetails(String fareSourceCode) async {
    try {
      final response = await _apiService.post(
        ApiConfig.flightDetail,
        data: fareSourceCode, // Send fareSourceCode as string
      );
      
      return FlightDetail.fromJson(response.data);
    } on DioException catch (e) {
      print('Flight details error: ${e.message}');
      return null;
    } catch (e) {
      print('Unexpected error getting flight details: $e');
      return null;
    }
  }
  
  /// Get fare rules
  Future<FareRulesResponse?> getFareRules(String fareSourceCode) async {
    try {
      final response = await _apiService.post(
        ApiConfig.fareRules,
        data: fareSourceCode, // Send fareSourceCode as string
      );
      
      return FareRulesResponse.fromJson(response.data);
    } on DioException catch (e) {
      print('Fare rules error: ${e.message}');
      return null;
    } catch (e) {
      print('Unexpected error getting fare rules: $e');
      return null;
    }
  }
  
  /// Check availability
  Future<AvailabilityResponse?> checkAvailability(
    String fareSourceCode,
    SearchRequest searchRequest,
  ) async {
    try {
      final request = {
        'fareSourceCode': fareSourceCode,
        'flightSearchModel': searchRequest.toJson(),
      };
      
      final response = await _apiService.post(
        ApiConfig.availability,
        data: request,
      );
      
      return AvailabilityResponse.fromJson(response.data);
    } on DioException catch (e) {
      print('Availability check error: ${e.message}');
      return null;
    } catch (e) {
      print('Unexpected error checking availability: $e');
      return null;
    }
  }
  
  /// Get availability flight details after selecting class
  /// Step 6 of workflow - Get detailed flight info with selected cabin class
  Future<AvailabilityFlightDetailsResponse?> getAvailabilityFlightDetails(
    AvailabilityFlightDetailsRequest request,
  ) async {
    try {
      final response = await _apiService.post(
        ApiConfig.availabilityFlightDetails,
        data: request.toJson(),
      );
      
      return AvailabilityFlightDetailsResponse.fromJson(response.data);
    } on DioException catch (e) {
      print('Availability flight details error: ${e.message}');
      return null;
    } catch (e) {
      print('Unexpected error getting availability flight details: $e');
      return null;
    }
  }
  
  /// Reprice ticket - verify current pricing
  /// Step 7 of workflow - Get updated price before booking
  Future<RepriceResponse?> repriceTicket(String fareSourceCode) async {
    try {
      final response = await _apiService.post(
        ApiConfig.reprice,
        data: fareSourceCode, // Send fareSourceCode as string
      );
      
      return RepriceResponse.fromJson(response.data);
    } on DioException catch (e) {
      print('Reprice error: ${e.message}');
      return null;
    } catch (e) {
      print('Unexpected error repricing ticket: $e');
      return null;
    }
  }
}

