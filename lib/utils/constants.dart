class AppConstants {
  // Passenger Type Codes
  static const String adultCode = 'ADT';
  static const String childCode = 'CHD';
  static const String infantCode = 'INF';
  
  // Aliases for compatibility
  static const String adultType = 'ADT';
  static const String childType = 'CHD';
  static const String infantType = 'INF';
  
  // Cabin Class Codes
  static const String economyClass = 'Y';
  static const String businessClass = 'C';
  static const String firstClass = 'F';
  static const String premiumClass = 'W';
  
  // Trip Type Codes
  static const int oneWay = 1;
  static const int roundTrip = 2;
  static const int multiCity = 3;
  
  // Refundable Options
  static const String refundable = 'O';
  static const String nonRefundable = 'N';
  
  // GDS Types
  static const String allGds = 'G';
  static const String lowCost = 'L';
  
  // Date Formats
  static const String apiDateFormat = 'yyyy-MM-dd';
  static const String displayDateFormat = 'dd/MM/yyyy';
  static const String displayTimeFormat = 'HH:mm';
  
  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const String recentSearchesKey = 'recent_searches';
  
  // Popular IATA Codes (for autocomplete)
  static const List<Map<String, String>> popularAirports = [
    {'code': 'ALG', 'name': 'Algiers - Houari Boumedienne'},
    {'code': 'TUN', 'name': 'Tunis - Carthage'},
    {'code': 'CDG', 'name': 'Paris - Charles de Gaulle'},
    {'code': 'ORY', 'name': 'Paris - Orly'},
    {'code': 'LHR', 'name': 'London - Heathrow'},
    {'code': 'DXB', 'name': 'Dubai - International'},
    {'code': 'IST', 'name': 'Istanbul - Airport'},
    {'code': 'CAI', 'name': 'Cairo - International'},
    {'code': 'JFK', 'name': 'New York - JFK'},
    {'code': 'LAX', 'name': 'Los Angeles - LAX'},
  ];
}

