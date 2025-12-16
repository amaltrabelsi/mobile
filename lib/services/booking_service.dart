
import 'package:dio/dio.dart';
import '../config/api_config.dart';
import '../models/booking/passenger_details.dart';
import '../models/booking/book_models.dart';
import '../models/booking/search_bookings.dart';
import '../models/booking/booking_detail.dart';
import 'api_service.dart';

/// Real Booking Service using actual Worldsoft API endpoints
class BookingService {
  final ApiService _apiService = ApiService();

  /// 1. Get passenger details template
  /// Endpoint: POST /api/flights/AirRevalidate/passengerDetails
  /// NOTE: This endpoint returns 500 without proper auth/session. Making it optional.
  Future<PassengerDetailsResponse?> getPassengerDetails() async {
    try {
      final response = await _apiService.post(
        ApiConfig.passengerDetails,
        data: {}, // Empty body - API may require auth token or session
      );

      return PassengerDetailsResponse.fromJson(response.data);
    } on DioException catch (e) {
      // Log but don't throw - template is optional
      print('PassengerDetails template unavailable: ${e.response?.statusCode} - ${e.message}');
      return null;
    } catch (e) {
      print('PassengerDetails template error: $e');
      return null;
    }
  }

  /// 2. Create booking (REAL endpoint)
  /// Endpoint: POST /api/flights/AirRevalidate/book
  Future<BookResponse> createBooking(BookRequest request) async {
    try {
      final response = await _apiService.post(
        ApiConfig.book,
        data: request.toJson(),
      );

      final bookResponse = BookResponse.fromJson(response.data);
      
      // Save to local storage if successful
      if (bookResponse.success && bookResponse.ref != null) {
        // TODO: Save to local storage
      }

      return bookResponse;
    } catch (e) {
      throw Exception('Failed to create booking: $e');
    }
  }

  /// 3. Cancel booking
  /// Endpoint: GET /api/flights/AirRevalidate/cancelBooking/{pnr}
  Future<String> cancelBooking(String pnr) async {
    try {
      final response = await _apiService.get(
        '${ApiConfig.cancelBooking}/$pnr',
      );

      return response.data['value'] ?? 'Booking cancelled';
    } catch (e) {
      throw Exception('Failed to cancel booking: $e');
    }
  }

  /// 4. Ticket order
  /// Endpoint: GET /api/flights/AirRevalidate/ticketOrder/{uniqueId}/{modReg}
  Future<String> ticketOrder(String uniqueId, String modeReg) async {
    try {
      final response = await _apiService.get(
        '${ApiConfig.ticketOrder}/$uniqueId/$modeReg',
      );

      return response.data['value'] ?? 'Ticket ordered';
    } catch (e) {
      throw Exception('Failed to order ticket: $e');
    }
  }

  /// 5. Void booking (within 24h)
  /// Endpoint: GET /api/flights/AirRevalidate/voidBooking/{uniqueId}
  Future<String> voidBooking(String uniqueId) async {
    try {
      final response = await _apiService.get(
        '${ApiConfig.voidBooking}/$uniqueId',
      );

      return response.data['value'] ?? 'Booking voided';
    } catch (e) {
      throw Exception('Failed to void booking: $e');
    }
  }

  /// 6. Search bookings
  /// Endpoint: POST /api/settings-flights/MessageQueues/searchBookings/2
  Future<List<BookingSummary>> searchBookings(
    SearchBookingsRequest request,
  ) async {
    try {
      final response = await _apiService.post(
        ApiConfig.searchBookings,
        data: request.toJson(),
      );

      if (response.data is List) {
        return (response.data as List)
            .map((e) => BookingSummary.fromJson(e))
            .toList();
      }

      return [];
    } catch (e) {
      throw Exception('Failed to search bookings: $e');
    }
  }

  /// 7. Get booking detail
  /// Endpoint: GET /api/settings-flights/MessageQueues/getBookingDetail/{pnr}/{ref}
  Future<BookingDetail> getBookingDetail(String pnr, String ref) async {
    try {
      final response = await _apiService.get(
        '${ApiConfig.getBookingDetail}/$pnr/$ref',
      );

      return BookingDetail.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to get booking detail: $e');
    }
  }
}

