class Validators {
  /// Email validation
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    
    return null;
  }
  
  /// Required field validation
  static String? validateRequired(String? value, [String? fieldName]) {
    if (value == null || value.trim().isEmpty) {
      return '${fieldName ?? "This field"} is required';
    }
    return null;
  }
  
  /// Passport number validation (single param version)
  static String? validatePassportNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Passport number is required';
    }
    
    if (value.length < 6 || value.length > 15) {
      return 'Passport number must be between 6-15 characters';
    }
    
    return null;
  }
  
  /// Passport number validation
  static String? validatePassport(String? value) {
    if (value == null || value.isEmpty) {
      return 'Passport number is required';
    }
    
    if (value.length < 6 || value.length > 12) {
      return 'Passport number must be between 6-12 characters';
    }
    
    return null;
  }
  
  /// Date validation (must be in the future)
  static String? validateFutureDate(DateTime? date, String fieldName) {
    if (date == null) {
      return '$fieldName is required';
    }
    
    if (date.isBefore(DateTime.now())) {
      return '$fieldName must be in the future';
    }
    
    return null;
  }
  
  /// Date validation (must be in the past for DOB)
  static String? validatePastDate(DateTime? date, String fieldName) {
    if (date == null) {
      return '$fieldName is required';
    }
    
    if (date.isAfter(DateTime.now())) {
      return '$fieldName must be in the past';
    }
    
    return null;
  }
  
  /// Phone number validation
  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }
    
    // Remove spaces and special characters
    final cleanValue = value.replaceAll(RegExp(r'[^\d+]'), '');
    
    if (cleanValue.length < 8) {
      return 'Phone number is too short';
    }
    
    return null;
  }
  
  /// Password validation
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    
    return null;
  }
  
  /// Validate passenger age for type
  static String? validatePassengerAge(DateTime? birthDate, String passengerType) {
    if (birthDate == null) return 'Birth date is required';
    
    final age = DateTime.now().difference(birthDate).inDays ~/ 365;
    
    switch (passengerType) {
      case 'ADT': // Adult
        if (age < 12) {
          return 'Adult must be 12 years or older';
        }
        break;
      case 'CHD': // Child
        if (age < 2 || age >= 12) {
          return 'Child must be between 2-11 years old';
        }
        break;
      case 'INF': // Infant
        if (age >= 2) {
          return 'Infant must be under 2 years old';
        }
        break;
    }
    
    return null;
  }
}

