

/// Passenger model for booking API (real endpoints)
class PassengerModel {
  final String? firstName;
  final String? lastName;
  final String? sexe; // M or F
  final String? birthday; // yyyy-MM-dd
  final String? passportNumber;
  final String? expiryDate; // yyyy-MM-dd
  final String? issueDate; // yyyy-MM-dd
  final String? country; // e.g., "TUN-TN"
  final String? nationality;
  final String? passengerTitle; // MS, MR, MRS
  final String? mail;
  final String? tel;
  final String? extraServices;
  final String? typeDoc; // P=Passport, N=National ID, R=Resident ID
  final String? countryIdty;
  final String? countryTel;
  final String? indTel; // +216
  final String? typeTel; // M=Mobile
  final String? codePromo;

  PassengerModel({
    this.firstName,
    this.lastName,
    this.sexe,
    this.birthday,
    this.passportNumber,
    this.expiryDate,
    this.issueDate,
    this.country,
    this.nationality,
    this.passengerTitle,
    this.mail,
    this.tel,
    this.extraServices,
    this.typeDoc,
    this.countryIdty,
    this.countryTel,
    this.indTel,
    this.typeTel,
    this.codePromo,
  });

  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'sexe': sexe,
      'birthday': birthday,
      'passportNumber': passportNumber,
      'expiryDate': expiryDate,
      'issueDate': issueDate,
      'country': country,
      'nationality': nationality,
      'passengerTitle': passengerTitle,
      'mail': mail,
      'tel': tel,
      'extraServices': extraServices,
      'typeDoc': typeDoc,
      'countryIdty': countryIdty,
      'countryTel': countryTel,
      'indTel': indTel,
      'typeTel': typeTel,
      'codePromo': codePromo,
    };
  }

  factory PassengerModel.fromJson(Map<String, dynamic> json) {
    return PassengerModel(
      firstName: json['firstName'],
      lastName: json['lastName'],
      sexe: json['sexe'],
      birthday: json['birthday'],
      passportNumber: json['passportNumber'],
      expiryDate: json['expiryDate'],
      issueDate: json['issueDate'],
      country: json['country'],
      nationality: json['nationality'],
      passengerTitle: json['passengerTitle'],
      mail: json['mail'],
      tel: json['tel'],
      extraServices: json['extraServices'],
      typeDoc: json['typeDoc'],
      countryIdty: json['countryIdty'],
      countryTel: json['countryTel'],
      indTel: json['indTel'],
      typeTel: json['typeTel'],
      codePromo: json['codePromo'],
    );
  }
}

/// Response from /passengerDetails endpoint
class PassengerDetailsResponse {
  final List<PassengerModel> adults;
  final List<PassengerModel> childs;
  final List<PassengerModel> infants;
  final List<PassengerModel> students;
  final List<PassengerModel> seniors;
  final List<PassengerModel> seamans;
  final List<PassengerModel> tiersFils;
  final String customerCharge;
  final int currency;
  final String typeVol;

  PassengerDetailsResponse({
    required this.adults,
    required this.childs,
    required this.infants,
    required this.students,
    required this.seniors,
    required this.seamans,
    required this.tiersFils,
    required this.customerCharge,
    required this.currency,
    required this.typeVol,
  });

  factory PassengerDetailsResponse.fromJson(Map<String, dynamic> json) {
    return PassengerDetailsResponse(
      adults: (json['adults'] as List?)
              ?.map((e) => PassengerModel.fromJson(e))
              .toList() ??
          [],
      childs: (json['childs'] as List?)
              ?.map((e) => PassengerModel.fromJson(e))
              .toList() ??
          [],
      infants: (json['infants'] as List?)
              ?.map((e) => PassengerModel.fromJson(e))
              .toList() ??
          [],
      students: (json['students'] as List?)
              ?.map((e) => PassengerModel.fromJson(e))
              .toList() ??
          [],
      seniors: (json['seniors'] as List?)
              ?.map((e) => PassengerModel.fromJson(e))
              .toList() ??
          [],
      seamans: (json['seamans'] as List?)
              ?.map((e) => PassengerModel.fromJson(e))
              .toList() ??
          [],
      tiersFils: (json['tiersFils'] as List?)
              ?.map((e) => PassengerModel.fromJson(e))
              .toList() ??
          [],
      customerCharge: json['customerCharge']?.toString() ?? '0',
      currency: json['currency'] ?? 0,
      typeVol: json['typeVol'] ?? 'O',
    );
  }
}

