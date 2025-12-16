

class PassportValidator {
  /// Validate passport number
  /// Rules:
  /// - Must be between 6 and 15 characters
  /// - No special characters or spaces allowed
  /// - Only alphanumeric characters
  static String? validatePassportNumber(String? passportNumber) {
    if (passportNumber == null || passportNumber.isEmpty) {
      return 'Passport number is required';
    }

    // Remove any whitespace
    final trimmed = passportNumber.trim();

    // Check length (6-15 characters)
    if (trimmed.length < 6) {
      return 'Passport number must be at least 6 characters';
    }
    if (trimmed.length > 15) {
      return 'Passport number must not exceed 15 characters';
    }

    // Check for special characters or spaces
   // Only alphanumeric characters allowed
    final validPattern = RegExp(r'^[a-zA-Z0-9]+$');
    if (!validPattern.hasMatch(trimmed)) {
      return 'Passport number must contain only letters and numbers (no spaces or special characters)';
    }

    return null; // Valid
  }

  /// Validate passport expiry date
  /// Rules:
  /// - Must not be expired
  /// - Must not expire before travel date
  static String? validatePassportExpiry(DateTime? expiryDate, DateTime? travelDate) {
    if (expiryDate == null) {
      return 'Passport expiry date is required';
    }

    final now = DateTime.now();
    
    // Check if already expired
    if (expiryDate.isBefore(now)) {
      return 'Passport has already expired';
    }

    // Check if expires before travel date
    if (travelDate != null && expiryDate.isBefore(travelDate)) {
      return 'Passport will expire before travel date';
    }

    return null; // Valid
  }

  /// Check uniqueness of passport numbers across all passengers
  /// Returns null if unique, error message if duplicate found
  static String? validatePassportUniquenessAcrossPassengers(
    String passportNumber,
    List<String> allPassportNumbers,
  ) {
    if (passportNumber.isEmpty) return null;

    final trimmed = passportNumber.trim().toUpperCase();
    final count = allPassportNumbers
        .map((p) => p.trim().toUpperCase())
        .where((p) => p == trimmed)
        .length;

    if (count > 1) {
      return 'This passport number is already used by another passenger';
    }

    return null; // Unique
  }

  /// Comprehensive validation for a single passenger
  static Map<String, String?> validatePassengerPassport({
    required String? passportNumber,
    required DateTime? expiryDate,
    DateTime? travelDate,
    List<String>? otherPassportNumbers,
  }) {
    return {
      'passportNumber': validatePassportNumber(passportNumber),
      'expiryDate': validatePassportExpiry(expiryDate, travelDate),
      'uniqueness': otherPassportNumbers != null && passportNumber != null
          ? validatePassportUniquenessAcrossPassengers(
              passportNumber,
              [passportNumber, ...otherPassportNumbers],
            )
          : null,
    };
  }

  /// Batch validate all passengers
  /// Returns Map of passenger index to validation errors
  static Map<int, Map<String, String?>> validateAllPassengers({
    required List<PassengerPassportData> passengers,
    DateTime? travelDate,
  }) {
    final Map<int, Map<String, String?>> validationErrors = {};
    final List<String> allPassportNumbers = passengers
        .map((p) => p.passportNumber ?? '')
        .where((p) => p.isNotEmpty)
        .toList();

    for (int i = 0; i < passengers.length; i++) {
      final passenger = passengers[i];
      final otherPassports = allPassportNumbers
          .where((p) => p != passenger.passportNumber)
          .toList();

      final errors = validatePassengerPassport(
        passportNumber: passenger.passportNumber,
        expiryDate: passenger.expiryDate,
        travelDate: travelDate,
        otherPassportNumbers: otherPassports,
      );

      // Only add if there are actual errors
      if (errors.values.any((error) => error != null)) {
        validationErrors[i] = errors;
      }
    }

    return validationErrors;
  }
}

/// Simple data class for passenger passport information
class PassengerPassportData {
  final String? passportNumber;
  final DateTime? expiryDate;

  PassengerPassportData({
    this.passportNumber,
    this.expiryDate,
  });
}

