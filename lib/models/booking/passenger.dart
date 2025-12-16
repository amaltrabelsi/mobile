class Passenger {
  final String title; // MR, MRS, MS, MISS, MSTR
  final String firstName;
  final String lastName;
  final String dateOfBirth;
  final String passengerType; // ADT, CHD, INF
  final String gender; // M, F
  final String nationality;
  final String passportNumber;
  final String passportExpiry;
  final String passportIssueCountry;
  final String? email;
  final String? phone;
  final String? typeDoc; // P, N, R
  final String? indTel; // +216
  final String? extraServices;

  
  Passenger({
    required this.title,
    required this.firstName,
    required this.lastName,
    required this.dateOfBirth,
    required this.passengerType,
    required this.gender,
    required this.nationality,
    required this.passportNumber,
    required this.passportExpiry,
    required this.passportIssueCountry,
    this.email,
    this.phone,
    this.typeDoc = 'P',
    this.indTel,
    this.extraServices,
  });
  
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'firstName': firstName,
      'lastName': lastName,
      'dateOfBirth': dateOfBirth,
      'passengerType': passengerType,
      'gender': gender,
      'nationality': nationality,
      'passportNumber': passportNumber,
      'passportExpiry': passportExpiry,
      'passportIssueCountry': passportIssueCountry,
      if (email != null) 'email': email,
      if (phone != null) 'phone': phone,
      if (typeDoc != null) 'typeDoc': typeDoc,
      if (indTel != null) 'indTel': indTel,
      if (extraServices != null) 'extraServices': extraServices,
    };
  }
  
  factory Passenger.fromJson(Map<String, dynamic> json) {
    return Passenger(
      title: json['title']?.toString() ?? '',
      firstName: json['firstName']?.toString() ?? '',
      lastName: json['lastName']?.toString() ?? '',
      dateOfBirth: json['dateOfBirth']?.toString() ?? '',
      passengerType: json['passengerType']?.toString() ?? '',
      gender: json['gender']?.toString() ?? '',
      nationality: json['nationality']?.toString() ?? '',
      passportNumber: json['passportNumber']?.toString() ?? '',
      passportExpiry: json['passportExpiry']?.toString() ?? '',
      passportIssueCountry: json['passportIssueCountry']?.toString() ?? '',
      email: json['email']?.toString(),
      phone: json['phone']?.toString(),
      typeDoc: json['typeDoc']?.toString(),
      indTel: json['indTel']?.toString(),
      extraServices: json['extraServices']?.toString(),
    );
  }
  
  String get fullName => '$title $firstName $lastName';
}

