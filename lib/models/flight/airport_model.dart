class Airport {
  final String code;
  final String name;
  final String city;
  final String country;

  const Airport({
    required this.code,
    required this.name,
    required this.city,
    required this.country,
  });

  // Mock Data - Major Airports
  static const List<Airport> mockAirports = [
    // Algeria
    Airport(code: 'ALG', name: 'Houari Boumediene', city: 'Algiers', country: 'Algeria'),
    Airport(code: 'ORN', name: 'Ahmed Ben Bella', city: 'Oran', country: 'Algeria'),
    Airport(code: 'CZL', name: 'Mohamed Boudiaf', city: 'Constantine', country: 'Algeria'),
    Airport(code: 'BJA', name: 'Soummam – Abane Ramdane', city: 'Bejaia', country: 'Algeria'),
    Airport(code: 'AAE', name: 'Rabah Bitat', city: 'Annaba', country: 'Algeria'),
    
    // France
    Airport(code: 'CDG', name: 'Charles de Gaulle', city: 'Paris', country: 'France'),
    Airport(code: 'ORY', name: 'Orly', city: 'Paris', country: 'France'),
    Airport(code: 'MRS', name: 'Provence', city: 'Marseille', country: 'France'),
    Airport(code: 'LYS', name: 'Saint-Exupéry', city: 'Lyon', country: 'France'),
    Airport(code: 'NCE', name: 'Côte d\'Azur', city: 'Nice', country: 'France'),

    // Tunisia
    Airport(code: 'TUN', name: 'Carthage', city: 'Tunis', country: 'Tunisia'),
    Airport(code: 'MIR', name: 'Habib Bourguiba', city: 'Monastir', country: 'Tunisia'),
    Airport(code: 'DJE', name: 'Zarzis', city: 'Djerba', country: 'Tunisia'),

    // Morocco
    Airport(code: 'CMN', name: 'Mohammed V', city: 'Casablanca', country: 'Morocco'),
    Airport(code: 'RAK', name: 'Menara', city: 'Marrakech', country: 'Morocco'),

    // Turkey
    Airport(code: 'IST', name: 'Istanbul', city: 'Istanbul', country: 'Turkey'),
    Airport(code: 'SAW', name: 'Sabiha Gokcen', city: 'Istanbul', country: 'Turkey'),

    // UAE
    Airport(code: 'DXB', name: 'International', city: 'Dubai', country: 'United Arab Emirates'),
    Airport(code: 'AUH', name: 'International', city: 'Abu Dhabi', country: 'United Arab Emirates'),

    // UK
    Airport(code: 'LHR', name: 'Heathrow', city: 'London', country: 'United Kingdom'),
    Airport(code: 'LGW', name: 'Gatwick', city: 'London', country: 'United Kingdom'),

    // Spain
    Airport(code: 'MAD', name: 'Barajas', city: 'Madrid', country: 'Spain'),
    Airport(code: 'BCN', name: 'El Prat', city: 'Barcelona', country: 'Spain'),
  ];
}
