import 'passenger_details.dart';

/// Book request for /AirRevalidate/book endpoint
class BookRequest {
  final List<PassengerModel> adults;
  final List<PassengerModel> childs;
  final List<PassengerModel> infants;
  final List<PassengerModel> students;
  final List<PassengerModel> seniors;
  final List<PassengerModel> seamans;
  final List<PassengerModel> tiersFils;
  final String fareSourceCode;
  final String email;
  final String phoneNumber;
  final String tel;
  final String modeReg; // CASH or CREDIT
  final String typeVol; // O, R, M
  final String customerCharge;
  final int currency;
  final String? countryTel;
  final String? indPaysTel;
  final String? typeTel;
  final Map<String, dynamic>? myIp;

  BookRequest({
    required this.adults,
    required this.childs,
    required this.infants,
    this.students = const [],
    this.seniors = const [],
    this.seamans = const [],
    this.tiersFils = const [],
    required this.fareSourceCode,
    required this.email,
    required this.phoneNumber,
    required this.tel,
    this.modeReg = 'CASH',
    this.typeVol = 'O',
    this.customerCharge = '0',
    this.currency = 0,
    this.countryTel,
    this.indPaysTel,
    this.typeTel = 'M',
    this.myIp,
  });

  Map<String, dynamic> toJson() {
    return {
      'adults': adults.map((e) => e.toJson()).toList(),
      'childs': childs.map((e) => e.toJson()).toList(),
      'infants': infants.map((e) => e.toJson()).toList(),
      'students': students.map((e) => e.toJson()).toList(),
      'seniors': seniors.map((e) => e.toJson()).toList(),
      'seamans': seamans.map((e) => e.toJson()).toList(),
      'tiersFils': tiersFils.map((e) => e.toJson()).toList(),
      'fareSourceCode': fareSourceCode,
      'email': email,
      'phoneNumber': phoneNumber,
      'tel': tel,
      'modeReg': modeReg,
      'typeVol': typeVol,
      'customerCharge': customerCharge,
      'currency': currency,
      'countryTel': countryTel,
      'indPaysTel': indPaysTel,
      'typeTel': typeTel,
      'myIp': myIp ?? {},
    };
  }
}

/// Book response from /AirRevalidate/book endpoint
class BookResponse {
  final bool success;
  final String? ref; // WS00XXX
  final String? numPnr;
  final String? message;
  final String? error;
  final RequiredFieldsToBook? requiredFieldsToBook;
  final String? soldeBlock;
  final double? totalFare;

  BookResponse({
    required this.success,
    this.ref,
    this.numPnr,
    this.message,
    this.error,
    this.requiredFieldsToBook,
    this.soldeBlock,
    this.totalFare,
  });

  factory BookResponse.fromJson(Map<String, dynamic> json) {
    // Handle different response formats
    final bool success = json['success'] == true || 
                        json['ref'] != null || 
                        json['numPnr'] != null;
    
    return BookResponse(
      success: success,
      ref: json['ref'] ?? json['uniqueId'],
      numPnr: json['numPnr'] ?? json['pnr'],
      message: json['message'] ?? json['value'],
      error: json['error'] ?? json['erreur'],
      requiredFieldsToBook: json['requiredFieldsToBook'] != null
          ? RequiredFieldsToBook.fromJson(json['requiredFieldsToBook'])
          : null,
      soldeBlock: json['soldeBlock']?.toString(),
      totalFare: json['totalFare'] != null ? (json['totalFare'] as num).toDouble() : null,
    );
  }
  
  // Getter for backward compatibility
  String? get pnr => numPnr;
}

/// Required fields for booking
class RequiredFieldsToBook {
  final bool dobRequired;
  final bool titleRequired;
  final bool genderRequired;
  final bool nationalityRequired;
  final bool passportNumberRequired;
  final bool passportExpiryRequired;
  final bool? issueCountryRequired;
  final bool? nationalIDRequired;

  RequiredFieldsToBook({
    required this.dobRequired,
    required this.titleRequired,
    required this.genderRequired,
    required this.nationalityRequired,
    required this.passportNumberRequired,
    required this.passportExpiryRequired,
    this.issueCountryRequired,
    this.nationalIDRequired,
  });

  factory RequiredFieldsToBook.fromJson(Map<String, dynamic> json) {
    return RequiredFieldsToBook(
      dobRequired: json['dobRequired'] ?? false,
      titleRequired: json['titleRequired'] ?? false,
      genderRequired: json['genderRequired'] ?? false,
      nationalityRequired: json['nationalityRequired'] ?? false,
      passportNumberRequired: json['passportNumberRequired'] ?? false,
      passportExpiryRequired: json['passportExpiryRequired'] ?? false,
      issueCountryRequired: json['issueCountryRequired'],
      nationalIDRequired: json['nationalIDRequired'],
    );
  }
}

