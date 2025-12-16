class ApiConfig {
  // Base URL
  static const String baseUrl = 'https://api.worldsoftgroup.com';
  
  // Authentication endpoints
  static const String auth = '/api/auth/b2b/login/token';
  static const String balance = '/api/shared/reftiers/currentsolde';
  
  // Flight endpoints
  // Flight endpoints
  static const String search = '/api/flights/AirLowFareSearch/searchTwo';
  static const String flightDetail = '/api/flights/AirLowFareSearch/flightDetail'; // Singular: Step 4
  static const String fareRules = '/api/flights/AirLowFareSearch/fareRules';
  static const String availability = '/api/flights/AirLowFareSearch/availability';
  static const String availabilityFlightDetails = '/api/flights/AirLowFareSearch/flightDetails'; // Plural: Step 6
  static const String reprice = '/api/flights/AirRevalidate/airRevalidate/CASH';
  
  // Booking endpoints (AirRevalidate)
  static const String passengerDetails = '/api/flights/AirRevalidate/passengerDetails';
  static const String book = '/api/flights/AirRevalidate/book';
  static const String cancelBooking = '/api/flights/AirRevalidate/cancelBooking';
  static const String ticketOrder = '/api/flights/AirRevalidate/ticketOrder';
  static const String voidBooking = '/api/flights/AirRevalidate/voidBooking';
  
  // Booking Management (MessageQueues)
  static const String searchBookings = '/api/settings-flights/MessageQueues/searchBookings/2';
  static const String getBookingDetail = '/api/settings-flights/MessageQueues/getBookingDetail';
  
  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  
  // Headers
  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
  
  static const Map<String, String> streamHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/stream+json',
  };
}

