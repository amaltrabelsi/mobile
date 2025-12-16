import 'package:intl/intl.dart';

class DateFormatter {
  static final DateFormat apiDateFormat = DateFormat('yyyy-MM-dd');
  static final DateFormat displayDateFormat = DateFormat('dd/MM/yyyy');
  static final DateFormat displayTimeFormat = DateFormat('HH:mm');
  static final DateFormat fullDateTimeFormat = DateFormat('dd/MM/yyyy HH:mm');
  
  /// Convert API date string to DateTime
  static DateTime? parseApiDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return null;
    try {
      return apiDateFormat.parse(dateString);
    } catch (e) {
      return null;
    }
  }
  
  /// Convert DateTime to API date string
  static String toApiDate(DateTime date) {
    return apiDateFormat.format(date);
  }
  
  /// Convert API date to display format
  static String toDisplayDate(String? apiDate) {
    if (apiDate == null || apiDate.isEmpty) return '';
    final date = parseApiDate(apiDate);
    if (date == null) return apiDate;
    return displayDateFormat.format(date);
  }
  
  /// Convert DateTime to display format
  static String formatDisplayDate(DateTime date) {
    return displayDateFormat.format(date);
  }
  
  /// Calculate duration between two times
  static String calculateDuration(String departureTime, String arrivalTime) {
    try {
      final departure = displayTimeFormat.parse(departureTime);
      final arrival = displayTimeFormat.parse(arrivalTime);
      
      var duration = arrival.difference(departure);
      if (duration.isNegative) {
        duration = duration + const Duration(hours: 24);
      }
      
      final hours = duration.inHours;
      final minutes = duration.inMinutes % 60;
      
      return '${hours}H ${minutes.toString().padLeft(2, '0')}M';
    } catch (e) {
      return '';
    }
  }
  
  /// Parse flight duration string (e.g., "01H 20M")
  static Duration? parseDuration(String? durationString) {
    if (durationString == null || durationString.isEmpty) return null;
    
    try {
      final regex = RegExp(r'(\d+)H\s*(\d+)M');
      final match = regex.firstMatch(durationString);
      
      if (match != null) {
        final hours = int.parse(match.group(1) ?? '0');
        final minutes = int.parse(match.group(2) ?? '0');
        return Duration(hours: hours, minutes: minutes);
      }
    } catch (e) {
      // Ignore parsing errors
    }
    
    return null;
  }
}

