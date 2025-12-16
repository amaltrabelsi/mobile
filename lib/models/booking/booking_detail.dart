/// Booking detail response from /getBookingDetail endpoint
class BookingDetail {
  final String userEmail;
  final String userTel;
  final String numPnr;
  final List<PassengerDetail> passengers;
  final List<SegmentDetail> segments;
  final dynamic extraServices;
  final String etat;
  final String? tktTimeLimit;
  final String? dateEtat;
  final String? editedBy;
  final bool success;
  final bool canBeVoid;
  final String? erreur;
  final String fareBasic;
  final String tax;
  final String totalFare;
  final String currencyCode;
  final String uniqueId;
  final String mntExtra;
  final String classVol;
  final String codeGds;
  final String idTiers;
  final String tiersName;
  final String? ticketedOn;
  final String? importedOn;
  final String sector;
  final String customerCharge;
  final dynamic decimalPlaces;
  final List<dynamic> history;
  final dynamic flightTickets;
  final bool canBeRefund;
  final bool canBeReIssue;
  final String? airlinePnr;
  final String user;
  final String officeId;

  BookingDetail({
    required this.userEmail,
    required this.userTel,
    required this.numPnr,
    required this.passengers,
    required this.segments,
    this.extraServices,
    required this.etat,
    this.tktTimeLimit,
    this.dateEtat,
    this.editedBy,
    required this.success,
    required this.canBeVoid,
    this.erreur,
    required this.fareBasic,
    required this.tax,
    required this.totalFare,
    required this.currencyCode,
    required this.uniqueId,
    required this.mntExtra,
    required this.classVol,
    required this.codeGds,
    required this.idTiers,
    required this.tiersName,
    this.ticketedOn,
    this.importedOn,
    required this.sector,
    required this.customerCharge,
    this.decimalPlaces,
    required this.history,
    this.flightTickets,
    required this.canBeRefund,
    required this.canBeReIssue,
    this.airlinePnr,
    required this.user,
    required this.officeId,
  });

  factory BookingDetail.fromJson(Map<String, dynamic> json) {
    return BookingDetail(
      userEmail: json['userEmail'] ?? '',
      userTel: json['userTel'] ?? '',
      numPnr: json['numPnr'] ?? '',
      passengers: (json['passengers'] as List?)
              ?.map((e) => PassengerDetail.fromJson(e))
              .toList() ??
          [],
      segments: (json['segments'] as List?)
              ?.map((e) => SegmentDetail.fromJson(e))
              .toList() ??
          [],
      extraServices: json['extraServices'],
      etat: json['etat'] ?? '',
      tktTimeLimit: json['tktTimeLimit'],
      dateEtat: json['dateEtat'],
      editedBy: json['editedBy'],
      success: json['success'] ?? false,
      canBeVoid: json['canBeVoid'] ?? false,
      erreur: json['erreur'],
      fareBasic: json['fareBasic']?.toString() ?? '0',
      tax: json['tax']?.toString() ?? '0',
      totalFare: json['totalFare']?.toString() ?? '0',
      currencyCode: json['currencyCode'] ?? '',
      uniqueId: json['uniqueId'] ?? '',
      mntExtra: json['mntExtra']?.toString() ?? '0',
      classVol: json['classVol'] ?? '',
      codeGds: json['codeGds'] ?? '',
      idTiers: json['idTiers']?.toString() ?? '',
      tiersName: json['tiersName'] ?? '',
      ticketedOn: json['ticketedOn'],
      importedOn: json['importedOn'],
      sector: json['sector'] ?? '',
      customerCharge: json['customerCharge']?.toString() ?? '0',
      decimalPlaces: json['decimalPlaces'],
      history: json['history'] ?? [],
      flightTickets: json['flightTickets'],
      canBeRefund: json['canBeRefund'] ?? false,
      canBeReIssue: json['canBeReIssue'] ?? false,
      airlinePnr: json['airlinePnr'],
      user: json['user'] ?? '',
      officeId: json['officeId'] ?? '',
    );
  }

  String get statusText {
    switch (etat.toUpperCase()) {
      case 'PENDING':
      case 'E':
        return 'Pending';
      case 'BOOKED':
      case 'B':
        return 'Booked';
      case 'TICKETED':
      case 'T':
        return 'Ticketed';
      case 'CANCLED':
      case 'CANCELLED':
      case 'A':
        return 'Cancelled';
      case 'REFUND':
      case 'R':
        return 'Refund';
      default:
        return etat;
    }
  }
}

/// Passenger detail in booking
class PassengerDetail {
  final String? email;
  final String? tel;
  final String idSeqImport;
  final String firstName;
  final String? lastName;
  final String? title;
  final String? passportNum;
  final String? numTicket;
  final String? ticket;
  final String? dtExpdocIdty;
  final String? psgBirthDate;
  final String? psgGender;
  final String? typeDoc;
  final String? nationalite;
  final String idPsg;

  PassengerDetail({
    this.email,
    this.tel,
    required this.idSeqImport,
    required this.firstName,
    this.lastName,
    this.title,
    this.passportNum,
    this.numTicket,
    this.ticket,
    this.dtExpdocIdty,
    this.psgBirthDate,
    this.psgGender,
    this.typeDoc,
    this.nationalite,
    required this.idPsg,
  });

  factory PassengerDetail.fromJson(Map<String, dynamic> json) {
    return PassengerDetail(
      email: json['email'],
      tel: json['tel'],
      idSeqImport: json['idSeqImport']?.toString() ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'],
      title: json['title'],
      passportNum: json['passportNum'],
      numTicket: json['numTicket'],
      ticket: json['ticket'],
      dtExpdocIdty: json['dtExpdocIdty'],
      psgBirthDate: json['psgBirthDate'],
      psgGender: json['psgGender'],
      typeDoc: json['typeDoc'],
      nationalite: json['nationalite'],
      idPsg: json['idPsg']?.toString() ?? '',
    );
  }

  String get fullName => '$firstName ${lastName ?? ''}'.trim();
}

/// Segment detail in booking
class SegmentDetail {
  final String dateDepart;
  final String dateArrivee;
  final String heureDepart;
  final String heureArrivee;
  final String villeDepNom;
  final String villeArrNom;
  final String villeDepCode;
  final String villeArrCode;
  final String? baggage;
  final String? duration;
  final String flightNum;
  final String codeCom;
  final String ordreSeg;
  final String? departureTerminal;
  final String? arrivalTerminal;
  final String? classeTarif;

  SegmentDetail({
    required this.dateDepart,
    required this.dateArrivee,
    required this.heureDepart,
    required this.heureArrivee,
    required this.villeDepNom,
    required this.villeArrNom,
    required this.villeDepCode,
    required this.villeArrCode,
    this.baggage,
    this.duration,
    required this.flightNum,
    required this.codeCom,
    required this.ordreSeg,
    this.departureTerminal,
    this.arrivalTerminal,
    this.classeTarif,
  });

  factory SegmentDetail.fromJson(Map<String, dynamic> json) {
    return SegmentDetail(
      dateDepart: json['dateDepart'] ?? '',
      dateArrivee: json['dateArrivee'] ?? '',
      heureDepart: json['heureDepart'] ?? '',
      heureArrivee: json['heureArrivee'] ?? '',
      villeDepNom: json['villeDepNom'] ?? '',
      villeArrNom: json['villeArrNom'] ?? '',
      villeDepCode: json['villeDepCode'] ?? '',
      villeArrCode: json['villeArrCode'] ?? '',
      baggage: json['baggage'],
      duration: json['duration'],
      flightNum: json['flightNum'] ?? '',
      codeCom: json['codeCom'] ?? '',
      ordreSeg: json['ordreSeg']?.toString() ?? '',
      departureTerminal: json['departureTerminal'],
      arrivalTerminal: json['arrivalTerminal'],
      classeTarif: json['classeTarif'],
    );
  }
}

