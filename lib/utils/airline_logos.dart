import 'dart:math';
import 'package:flutter/material.dart';

class AirlineLogos {
  // Mapping complet des codes IATA vers les noms complets
  static const Map<String, String> airlineData = {
    // Compagnies africaines
    'AH': 'Air Algérie',
    'DA': 'Air Algérie',
    'AT': 'Royal Air Maroc',
    'TU': 'Tunisair',
    'MS': 'EgyptAir',
    'ET': 'Ethiopian Airlines',
    'KQ': 'Kenya Airways',
    'SA': 'South African Airways',
    'WB': 'RwandAir',
    'UL': 'SriLankan Airlines',
    'AF': 'Air France',
    'TK': 'Turkish Airlines',
    'EK': 'Emirates',
    'QR': 'Qatar Airways',
    'LH': 'Lufthansa',
    'BA': 'British Airways',
    'KL': 'KLM Royal Dutch Airlines',
    'IB': 'Iberia',
    'AZ': 'ITA Airways',
    'TP': 'TAP Air Portugal',
    'SN': 'Brussels Airlines',
    'LX': 'SWISS',
    'OS': 'Austrian Airlines',
    'SK': 'SAS Scandinavian Airlines',
    'AY': 'Finnair',
    'LO': 'LOT Polish Airlines',
    'SU': 'Aeroflot',
    'SV': 'Saudia',
    'EY': 'Etihad Airways',
    'RJ': 'Royal Jordanian',
    'WY': 'Oman Air',
    'GF': 'Gulf Air',
    'KU': 'Kuwait Airways',
    'SQ': 'Singapore Airlines',
    'CX': 'Cathay Pacific',
    'JL': 'Japan Airlines',
    'NH': 'ANA All Nippon Airways',
    'TG': 'Thai Airways',
    'OZ': 'Asiana Airlines',
    'KE': 'Korean Air',
    'CI': 'China Airlines',
    'BR': 'EVA Air',
    'AA': 'American Airlines',
    'DL': 'Delta Air Lines',
    'UA': 'United Airlines',
    'AC': 'Air Canada',
    'LA': 'LATAM Airlines',
    'AV': 'Avianca',
    'FR': 'Ryanair',
    'U2': 'EasyJet',
    'VY': 'Vueling',
    'W6': 'Wizz Air',
    'DY': 'Norwegian Air Shuttle',
    'PC': 'Pegasus Airlines',
    'FZ': 'Flydubai',
    'AI': 'Air India',
    'QF': 'Qantas',
    'NZ': 'Air New Zealand',
    'VA': 'Virgin Australia',
    'B6': 'JetBlue',
    'WN': 'Southwest Airlines',
    'AS': 'Alaska Airlines',
    'NK': 'Spirit Airlines',
    'G3': 'Gol Transportes Aéreos',
    'JJ': 'LATAM Brasil',
    'CM': 'Copa Airlines',
    'TA': 'Avianca El Salvador',
    'AM': 'Aeroméxico',
    'MX': 'Mexicana de Aviación',
    'PR': 'Philippine Airlines',
    'GA': 'Garuda Indonesia',
    'MH': 'Malaysia Airlines',
    'VN': 'Vietnam Airlines',

    'BG': 'Biman Bangladesh Airlines',
    'PK': 'Pakistan International Airlines',

    'BT': 'Air Baltic',
    'FI': 'Icelandair',
    'D8': 'Norwegian Air International',

    'KM': 'Air Malta',
    'JU': 'Air Serbia',
    'OU': 'Croatia Airlines',
    'ME': 'Middle East Airlines',

    'J9': 'Jazeera Airways',
    'R5': 'Jordan Aviation',
    'XY': 'Nas Air',
    'OV': 'SalamAir',


    'G9': 'Air Arabia',
    '3O': 'Air Arabia Maroc',
    '9U': 'Air Moldova',
    '8U': 'Afriqiyah Airways',
    '9Q': 'Afriqiyah Airways',
    'ZW': 'Air Wisconsin',

  };

  // API pour récupérer les logos en ligne
  static String getLogoUrl(String airline, {int size = 200}) {
    final code = getAirlineCode(airline);
    
    // Utilise un proxy CORS pour le développement web pour contourner les restrictions
    // En production, il faudrait utiliser votre propre backend comme proxy
    const proxyUrl = 'https://corsproxy.io/?';
    final targetUrl = 'https://images.kiwi.com/airlines/64/${code.toUpperCase()}.png';
    return '$proxyUrl${Uri.encodeComponent(targetUrl)}';
  }
  
  // Obtenir le domaine pour Clearbit
  static String getAirlineDomain(String code) {
    final domainMap = {
      'AF': 'airfrance.com',
      'LH': 'lufthansa.com',
      'BA': 'britishairways.com',
      'EK': 'emirates.com',
      'QR': 'qatarairways.com',
      'TK': 'turkishairlines.com',
      'SQ': 'singaporeair.com',
      'CX': 'cathaypacific.com',
      'AA': 'aa.com',
      'DL': 'delta.com',
      'UA': 'united.com',
      'AC': 'aircanada.com',
      'JL': 'jal.co.jp',
      'NH': 'ana.co.jp',
      'KE': 'koreanair.com',
      'OZ': 'flyasiana.com',
      'TG': 'thaiairways.com',
      'MH': 'malaysiaairlines.com',
      'BR': 'evaair.com',
      'CI': 'china-airlines.com',
      'CZ': 'csair.com',
      'MU': 'ceair.com',
      'CA': 'airchina.com',
      'HU': 'hnair.com',
      'ZH': 'shenzhenair.com',
      '3U': 'sichuanair.com',
      'MF': 'xiamenair.com',
      'FM': 'shanghai-air.com',
      'KN': 'airchangan.com',
      '9C': 'springairlines.com',
      'HO': 'juneyaoair.com',
      'JD': 'capitalairlines.com',
      'GS': 'tianjin-air.com',
      'PN': 'westair.cn',
      'RY': 'royalbrunei.com',
      'BI': 'flyroyalbrunei.com',
      'AK': 'airasia.com',
      'FD': 'airasia.com',
      'QZ': 'airasia.com',
      'Z2': 'airasia.com',
      'D7': 'airasia.com',
      'JQ': 'jetstar.com',
      'GK': 'jetstar.com',
      '3K': 'jetstar.com',
      'BL': 'jetstar.com',
      'VA': 'virginaustralia.com',
      'DJ': 'virginaustralia.com',
      'TT': 'tigerair.com.au',
      'TR': 'scoot.com',
      'TZ': 'scoot.com',
      'XW': 'scoot.com',
      'SL': 'thaismileair.com',
      'WE': 'thaismileair.com',
      'XJ': 'thaismileair.com',
      'DD': 'nokair.com',
      'HD': 'airdo.jp',
      'BC': 'skymark.co.jp',
      '7G': 'starflyer.jp',
      'NQ': 'airdo.jp',
      'JW': 'vanilla-air.com',
      'MM': 'peachaviation.com',
      'G8': 'goair.in',
      'I5': 'airasia.in',
      '6E': 'indigo.in',
      'SG': 'spicejet.com',
      'UK': 'airvistara.com',
      'AI': 'airindia.in',
      '9W': 'jetairways.com',
      'S2': 'jetkonnect.com',
      'IT': 'trujet.com',
      '2T': 'trujet.com',
      'QP': 'airkenya.com',
      '4K': 'airkenya.com',
      'KQ': 'kenya-airways.com',
      'WB': 'rwandair.com',
      'ET': 'ethiopianairlines.com',
      'SA': 'flysaa.com',
      'TA': 'avianca.com',
      'CM': 'copaair.com',
      'AV': 'avianca.com',
      'LA': 'latam.com',
      'JJ': 'latam.com',
      'AD': 'azul.com',
      'G3': 'voegol.com.br',
      'H2': 'skyairline.com',
      'JA': 'jetaircaribe.com',
      'KM': 'airmalta.com',
      'UX': 'air-europa.com',
      'VY': 'vueling.com',
      'FR': 'ryanair.com',
      'U2': 'easyjet.com',
      'LS': 'jet2.com',
      'BY': 'tui.co.uk',
      'MT': 'thomson.co.uk',
      'TOM': 'thomson.co.uk',
      'FI': 'icelandair.com',
      'DY': 'norwegian.com',
      'SK': 'sas.no',
      'AY': 'finnair.com',
      'BT': 'airbaltic.com',
      'LO': 'lot.com',
      'OS': 'austrian.com',
      'LX': 'swiss.com',
      'SN': 'brusselsairlines.com',
      'BE': 'flybe.com',
      'BA': 'britishairways.com',
      'VS': 'virginatlantic.com',
      'KL': 'klm.com',
      'AF': 'airfrance.com',
      'IB': 'iberia.com',
      'TP': 'flytap.com',
      'AZ': 'itaspa.com',
      'SU': 'aeroflot.ru',
      'S7': 's7.ru',
      'U6': 'uralairlines.ru',
      '5N': 'smartavia.ru',
      'FV': 'rossiya-airlines.com',
      'UN': 'transaero.ru',
      'D2': 'severstalair.com',
      'EO': 'polarair.ru',
      'Y7': 'nordwindairlines.ru',
      'DP': 'davinci.ru',
      'N4': 'nordstar.ru',
      'GH': 'globus.ru',
      '7R': 'rusline.ru',
      '6W': 'saravia.ru',
      'B2': 'belavia.by',
      'B3': 'flymojo.com',
      'BT': 'airbaltic.com',
    };
    
    return domainMap[code] ?? '$code-airlines.com';
  }

  // Obtenir le nom complet de la compagnie
  static String getAirlineName(String input) {
    if (input.isEmpty) return 'Unknown Airline';
    
    // Nettoyer l'entrée
    String cleanInput = input.trim();
    
    // Si c'est un code IATA (2-3 lettres majuscules)
    if (cleanInput.length <= 3 && cleanInput == cleanInput.toUpperCase()) {
      return airlineData[cleanInput] ?? _formatAirlineName(cleanInput);
    }
    
    // Chercher par code entre parenthèses
    final codeMatch = RegExp(r'\(([A-Z]{2,3})\)').firstMatch(cleanInput);
    if (codeMatch != null) {
      final code = codeMatch.group(1)!;
      return airlineData[code] ?? _formatAirlineName(code);
    }
    
    // Si le nom contient un code connu
    for (var entry in airlineData.entries) {
      if (cleanInput.contains(entry.key) || cleanInput.contains(entry.value)) {
        return entry.value;
      }
    }
    
    return _formatAirlineName(cleanInput);
  }

  // Obtenir le code IATA
  static String getAirlineCode(String input) {
    if (input.isEmpty) return 'XX';
    
    // Si c'est déjà un code IATA
    if (input.length <= 3 && input == input.toUpperCase()) {
      return airlineData.containsKey(input) ? input : 'XX';
    }
    
    // Chercher le code dans le nom
    final codeMatch = RegExp(r'\(([A-Z]{2,3})\)').firstMatch(input);
    if (codeMatch != null) {
      return codeMatch.group(1)!;
    }
    
    // Chercher par nom
    for (var entry in airlineData.entries) {
      if (input.contains(entry.value)) {
        return entry.key;
      }
    }
    
    return 'XX';
  }

  // Formater le nom de la compagnie
  static String _formatAirlineName(String input) {
    if (input.length <= 3) {
      return input + ' Airlines';
    }
    return input;
  }

  // Générer une couleur basée sur le code
  static Color getAirlineColor(String code) {
    if (code == 'XX') return Colors.grey;
    
    final hash = code.codeUnits.fold<int>(0, (prev, char) => prev + char);
    final hue = hash % 360;
    
    // Éviter les couleurs trop claires ou trop foncées
    return HSLColor.fromAHSL(1.0, hue.toDouble(), 0.65, 0.55).toColor();
  }

  // Vérifier si la compagnie existe dans la base
  static bool hasAirline(String input) {
    final code = getAirlineCode(input);
    return code != 'XX' && airlineData.containsKey(code);
  }
}
