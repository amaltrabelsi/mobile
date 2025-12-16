import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../config/app_theme.dart';

/// Widget pour afficher le logo d'une compagnie aérienne
/// Supporte les codes IATA des compagnies aériennes principales
class AirlineLogo extends StatelessWidget {
  final String airlineCode;
  final double size;
  final bool showName;
  final String? airlineName;

  const AirlineLogo({
    super.key,
    required this.airlineCode,
    this.size = 40,
    this.showName = false,
    this.airlineName,
  });

  /// Mapping des codes IATA vers les URLs des logos
  /// Utilise des services publics pour récupérer les logos
  /// Mapping des codes IATA vers les URLs des logos
  /// Utilise l'API Travelpayouts qui est CORS-friendly et utilise directement les codes IATA
  static String _getAirlineLogoUrl(String code) {
    return 'https://pics.avs.io/200/200/${code.toUpperCase()}.png';
  }

  // _getAirlineDomain n'est plus nécessaire avec Travelpayouts

  /// Noms complets des compagnies aériennes
  static String getAirlineName(String code) {
    final codeUpper = code.toUpperCase();
    final names = {
      'AH': 'Air Algérie',
      'AF': 'Air France',
      'EK': 'Emirates',
      'QR': 'Qatar Airways',
      'LH': 'Lufthansa',
      'BA': 'British Airways',
      'TK': 'Turkish Airlines',
      'EY': 'Etihad Airways',
      'SQ': 'Singapore Airlines',
      'CX': 'Cathay Pacific',
      'JL': 'Japan Airlines',
      'AA': 'American Airlines',
      'DL': 'Delta Air Lines',
      'UA': 'United Airlines',
      'KL': 'KLM',
      'IB': 'Iberia',
      'LX': 'Swiss',
      'OS': 'Austrian Airlines',
      'SN': 'Brussels Airlines',
      'TP': 'TAP Air Portugal',
      'MS': 'EgyptAir',
      'RJ': 'Royal Jordanian',
      'SV': 'Saudia',
      'GF': 'Gulf Air',
      'KU': 'Kuwait Airways',
      'WY': 'Oman Air',
      'FZ': 'Flydubai',
      'J9': 'Jazeera Airways',
      'G9': 'Air Arabia',
      '3O': 'Air Arabia Maroc',
      'TU': 'Tunisair',
      'AT': 'Royal Air Maroc',
      'HM': 'Air Madagascar',
      'KQ': 'Kenya Airways',
      'ET': 'Ethiopian Airlines',
      'SA': 'South African Airways',
      'WB': 'RwandAir',
    };
    return names[codeUpper] ?? codeUpper;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: AppTheme.white,
            borderRadius: BorderRadius.circular(size * 0.2),
            border: Border.all(
              color: AppTheme.mediumGray,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: AppTheme.black.withValues(alpha: 0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(size * 0.2),
            child: CachedNetworkImage(
              imageUrl: _getAirlineLogoUrl(airlineCode),
              width: size,
              height: size,
              fit: BoxFit.contain,
              placeholder: (context, url) => Container(
                color: AppTheme.lightGray,
                child: Center(
                  child: Text(
                    airlineCode.toUpperCase(),
                    style: TextStyle(
                      fontSize: size * 0.3,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.darkGray,
                    ),
                  ),
                ),
              ),
              errorWidget: (context, url, error) => Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppTheme.lightBlue,
                      AppTheme.primaryBlue,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Center(
                  child: Text(
                    airlineCode.toUpperCase(),
                    style: TextStyle(
                      fontSize: size * 0.3,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        if (showName)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              airlineName ?? getAirlineName(airlineCode),
              style: TextStyle(
                fontSize: size * 0.25,
                fontWeight: FontWeight.w500,
                color: AppTheme.darkGray,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
    );
  }
}

