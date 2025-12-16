/// Search bookings request for /MessageQueues/searchBookings endpoint
class SearchBookingsRequest {
  final String? airline;
  final String? bookingDateFrom; // yyyy-MM-dd
  final String? bookingDateTo; // yyyy-MM-dd
  final String? domestic;
  final List<String>? etatResa; // E, B, T, A, R
  final String? numPnr;
  final String? passenger;
  final String? ref;
  final String? ticketNum;
  final bool? ticketsForToday;
  final String? ticktedDateFrom;
  final String? ticktedDateTo;
  final String? travelDateFrom;
  final String? travelDateTo;

  SearchBookingsRequest({
    this.airline,
    this.bookingDateFrom,
    this.bookingDateTo,
    this.domestic,
    this.etatResa,
    this.numPnr,
    this.passenger,
    this.ref,
    this.ticketNum,
    this.ticketsForToday = false,
    this.ticktedDateFrom,
    this.ticktedDateTo,
    this.travelDateFrom,
    this.travelDateTo,
  });

  Map<String, dynamic> toJson() {
    return {
      'airline': airline ?? '',
      'bookingDateFrom': bookingDateFrom ?? '',
      'bookingDateTo': bookingDateTo ?? '',
      'domestic': domestic ?? '',
      'etatResa': etatResa ?? ['E', 'B', 'T', 'A', 'R'],
      'numPnr': numPnr ?? '',
      'passenger': passenger ?? '',
      'ref': ref ?? '',
      'ticketNum': ticketNum ?? '',
      'ticketsForToday': ticketsForToday,
      'ticktedDateFrom': ticktedDateFrom,
      'ticktedDateTo': ticktedDateTo,
      'travelDateFrom': travelDateFrom,
      'travelDateTo': travelDateTo,
    };
  }
}

/// Booking summary from search results
class BookingSummary {
  final String ref;
  final String passenger;
  final String sector;
  final String travelDate;
  final String? bookingDate;
  final String numPnr;
  final String? classeVol;
  final String etat; // E=Pending, B=Booked, T=Ticketed, A=Cancelled, R=Refund
  final String? tktTimelimit;
  final String? editedBy;
  final String? editedDate;
  final String? flightNumber;
  final double totalFare;
  final double fare;
  final String? idTiers;
  final String codeDevise;
  final String tiersName;
  final String codeGds;
  final String codeComp;
  final String userName;
  final String? numTicket;
  final String? txtVendorRemarks;
  final String? canceledDate;
  final String? ticketedDate;
  final String datePnr;
  final String createDate;
  final int? idSeqimport;

  BookingSummary({
    required this.ref,
    required this.passenger,
    required this.sector,
    required this.travelDate,
    this.bookingDate,
    required this.numPnr,
    this.classeVol,
    required this.etat,
    this.tktTimelimit,
    this.editedBy,
    this.editedDate,
    this.flightNumber,
    required this.totalFare,
    required this.fare,
    this.idTiers,
    required this.codeDevise,
    required this.tiersName,
    required this.codeGds,
    required this.codeComp,
    required this.userName,
    this.numTicket,
    this.txtVendorRemarks,
    this.canceledDate,
    this.ticketedDate,
    required this.datePnr,
    required this.createDate,
    this.idSeqimport,
  });

  factory BookingSummary.fromJson(Map<String, dynamic> json) {
    return BookingSummary(
      ref: json['ref'] ?? '',
      passenger: json['passenger'] ?? '',
      sector: json['sector'] ?? '',
      travelDate: json['travelDate'] ?? '',
      bookingDate: json['bookingDate'],
      numPnr: json['numPnr'] ?? '',
      classeVol: json['classeVol'],
      etat: json['etat'] ?? '',
      tktTimelimit: json['tktTimelimit'],
      editedBy: json['editedBy'],
      editedDate: json['editedDate'],
      flightNumber: json['flightNumber'],
      totalFare: (json['totalFare'] ?? 0).toDouble(),
      fare: (json['fare'] ?? 0).toDouble(),
      idTiers: json['idTiers'],
      codeDevise: json['codeDevise'] ?? '',
      tiersName: json['tiersName'] ?? '',
      codeGds: json['codeGds'] ?? '',
      codeComp: json['codeComp'] ?? '',
      userName: json['userName'] ?? '',
      numTicket: json['numTicket'],
      txtVendorRemarks: json['txtVendorRemarks'],
      canceledDate: json['canceledDate'],
      ticketedDate: json['ticketedDate'],
      datePnr: json['datePnr'] ?? '',
      createDate: json['createDate'] ?? '',
      idSeqimport: json['idSeqimport'],
    );
  }

  String get statusText {
    switch (etat) {
      case 'E':
        return 'Pending';
      case 'B':
        return 'Booked';
      case 'T':
        return 'Ticketed';
      case 'A':
        return 'Cancelled';
      case 'R':
        return 'Refund';
      default:
        return etat;
    }
  }
}

