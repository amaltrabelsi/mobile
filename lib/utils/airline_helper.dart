import 'package:flutter/material.dart';

/// Helper class for airline logos and information
class AirlineHelper {
  // Map of airline codes to their names
  static const Map<String, String> airlineNames = {
    'AH': 'Air Algérie',
    'AF': 'Air France',
    'BA': 'British Airways',
    'EK': 'Emirates',
    'QR': 'Qatar Airways',
    'TK': 'Turkish Airlines',
    'LH': 'Lufthansa',
    'KL': 'KLM Royal Dutch Airlines',
    'EY': 'Etihad Airways',
    'SV': 'Saudi Arabian Airlines',
    'MS': 'EgyptAir',
    'AT': 'Royal Air Maroc',
    'UX': 'Air Europa',
    'IB': 'Iberia',
    'AZ': 'ITA Airways',
    'OS': 'Austrian Airlines',
    'SN': 'Brussels Airlines',
    'TP': 'TAP Air Portugal',
    'LX': 'Swiss International Air Lines',
    'SK': 'Scandinavian Airlines',
    'AY': 'Finnair',
    'FR': 'Ryanair',
    'U2': 'easyJet',
    'VY': 'Vueling',
    'W6': 'Wizz Air',
    'DL': 'Delta Air Lines',
    'AA': 'American Airlines',
    'UA': 'United Airlines',
    'AC': 'Air Canada',
    'NH': 'All Nippon Airways',
    'SQ': 'Singapore Airlines',
    'CX': 'Cathay Pacific',
    'TG': 'Thai Airways',
    'MH': 'Malaysia Airlines',
    'GA': 'Garuda Indonesia',
    'QF': 'Qantas',
    'NZ': 'Air New Zealand',
    'SA': 'South African Airways',
    'ET': 'Ethiopian Airlines',
    'KQ': 'Kenya Airways',
  };

  // Get airline name from code
  static String getAirlineName(String code) {
    return airlineNames[code.toUpperCase()] ?? code;
  }

  // Get airline logo widget (using colored containers with initials for now)
  static Widget getAirlineLogo(String code, {double size = 40}) {
    final color = _getAirlineColor(code);
    
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Text(
          code.toUpperCase(),
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: size * 0.35,
          ),
        ),
      ),
    );
  }

  // Get airline specific color
  static Color _getAirlineColor(String code) {
    final colors = {
      'AH': const Color(0xFF008C45), // Air Algérie - Green
      'AF': const Color(0xFF002157), // Air France - Navy
      'BA': const Color(0xFF075AAA), // British Airways - Blue
      'EK': const Color(0xFFD71921), // Emirates - Red
      'QR': const Color(0xFF5C0A2F), // Qatar - Burgundy
      'TK': const Color(0xFFE30A17), // Turkish - Red
      'LH': const Color(0xFF05164D), // Lufthansa - Dark Blue
      'KL': const Color(0xFF00A1DE), // KLM - Light Blue
      'EY': const Color(0xFFBF8B2E), // Etihad - Gold
      'SV': const Color(0xFF006C35), // Saudia - Green
      'MS': const Color(0xFFB4975A), // EgyptAir - Gold
      'AT': const Color(0xFFD0103A), // Royal Air Maroc - Red
      'FR': const Color(0xFFFFC300), // Ryanair - Yellow
      'U2': const Color(0xFFFF6600), // easyJet - Orange
      'DL': const Color(0xFFCE1126), // Delta - Red
      'AA': const Color(0xFF0078D2), // American - Blue
      'UA': const Color(0xFF0033A0), // United - Blue
      'SQ': const Color(0xFF00205B), // Singapore Airlines - Navy
    };
    
    return colors[code.toUpperCase()] ?? const Color(0xFF0066CC);
  }

  // Get all supported airline codes
  static List<String> getAllAirlineCodes() {
    return airlineNames.keys.toList()..sort();
  }

  // Search airlines by name or code
  static List<Map<String, String>> searchAirlines(String query) {
    if (query.isEmpty) return [];
    
    final lowerQuery = query.toLowerCase();
    return airlineNames.entries
        .where((entry) =>
            entry.key.toLowerCase().contains(lowerQuery) ||
            entry.value.toLowerCase().contains(lowerQuery))
        .map((entry) => {'code': entry.key, 'name': entry.value})
        .toList();
  }
}

