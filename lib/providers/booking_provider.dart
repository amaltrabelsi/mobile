import 'package:flutter/foundation.dart';
import '../models/booking/passenger_details.dart';
import '../models/booking/passenger.dart';
import '../models/booking/book_models.dart';
import '../models/booking/search_bookings.dart';
import '../models/booking/booking_detail.dart';
import '../services/booking_service.dart';

class BookingProvider extends ChangeNotifier {
  final BookingService _bookingService = BookingService();

  // Passenger template
  PassengerDetailsResponse? _passengerTemplate;
  PassengerDetailsResponse? get passengerTemplate => _passengerTemplate;

  // Booking state
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  BookResponse? _bookingResult;
  BookResponse? get bookingResult => _bookingResult;

  // My bookings
  List<BookingSummary> _myBookings = [];
  List<BookingSummary> get myBookings => _myBookings;

  bool _isLoadingBookings = false;
  bool get isLoadingBookings => _isLoadingBookings;

  String? _bookingsError;
  String? get bookingsError => _bookingsError;

  // Current booking detail
  BookingDetail? _currentBookingDetail;
  BookingDetail? get currentBookingDetail => _currentBookingDetail;

  bool _isLoadingDetail = false;
  bool get isLoadingDetail => _isLoadingDetail;

  /// Fetch passenger template
  Future<void> fetchPassengerTemplate() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _passengerTemplate = await _bookingService.getPassengerDetails();

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Legacy properties for old booking screens
  List<dynamic> _passengers = [];
  List<dynamic> get passengers => _passengers;
  
  String? _contactEmail;
  String? get contactEmail => _contactEmail;
  
  String? _contactPhone;
  String? get contactPhone => _contactPhone;
  
  bool get isBooking => _isLoading;
  String? get bookingError => _error;
  
  /// Create booking with real endpoint
  Future<bool> createBooking(String fareSourceCode) async {
    try {
      _isLoading = true;
      _error = null;
      _bookingResult = null;
      notifyListeners();

      // 1. Map passengers to PassengerModel
      final List<PassengerModel> adults = [];
      final List<PassengerModel> childs = [];
      final List<PassengerModel> infants = [];

      for (var p in _passengers) {
        // Ensure p is of type Passenger
        if (p is! Passenger) continue;

        final model = PassengerModel(
          firstName: p.firstName,
          lastName: p.lastName,
          sexe: p.gender,
          birthday: p.dateOfBirth, // Format is already YYYY-MM-DD from form
          passportNumber: p.passportNumber,
          expiryDate: p.passportExpiry,
          issueDate: null, 
          country: '${p.passportIssueCountry}-${p.nationality}', // e.g. DZ-DZ. Adjust if API expects ISO3-ISO2
          nationality: p.nationality,
          passengerTitle: p.title,
          mail: _contactEmail,
          tel: _contactPhone,
          typeDoc: p.typeDoc ?? 'P',
          typeTel: 'M', // Mobile
          indTel: p.indTel ?? '+213', // Use passenger specific or default
          countryIdty: '${p.passportIssueCountry}-${p.nationality}',
        );

        if (p.passengerType == 'ADT') {
          adults.add(model);
        } else if (p.passengerType == 'CHD') {
          childs.add(model);
        } else if (p.passengerType == 'INF') {
          infants.add(model);
        }
      }

      // 2. Create BookRequest
      final request = BookRequest(
        adults: adults,
        childs: childs,
        infants: infants,
        fareSourceCode: fareSourceCode,
        email: _contactEmail ?? '',
        phoneNumber: _contactPhone ?? '',
        tel: _contactPhone ?? '',
        modeReg: 'CASH',
        typeVol: 'O',
        customerCharge: '0',
        currency: 0,
        countryTel: 'DZ', 
        indPaysTel: '+213', // TODO: Extract from phone number if possible
      );

      // 3. Call API
      _bookingResult = await _bookingService.createBooking(request);

      _isLoading = false;
      notifyListeners();

      return _bookingResult?.success ?? false;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Cancel booking by PNR
  Future<bool> cancelBookingByPnr(String pnr) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      await _bookingService.cancelBooking(pnr);

      _isLoading = false;
      notifyListeners();

      // Refresh bookings list
      await searchMyBookings(SearchBookingsRequest());

      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Ticket booking
  Future<bool> ticketBooking(String uniqueId, String modeReg) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      await _bookingService.ticketOrder(uniqueId, modeReg);

      _isLoading = false;
      notifyListeners();

      // Refresh booking detail
      if (_currentBookingDetail != null) {
        await loadBookingDetail(
          _currentBookingDetail!.numPnr,
          _currentBookingDetail!.uniqueId,
        );
      }

      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Void booking (within 24h)
  Future<bool> voidBooking(String uniqueId) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      await _bookingService.voidBooking(uniqueId);

      _isLoading = false;
      notifyListeners();

      // Refresh booking detail
      if (_currentBookingDetail != null) {
        await loadBookingDetail(
          _currentBookingDetail!.numPnr,
          _currentBookingDetail!.uniqueId,
        );
      }

      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Search my bookings
  Future<void> searchMyBookings(SearchBookingsRequest request) async {
    try {
      _isLoadingBookings = true;
      _bookingsError = null;
      notifyListeners();

      _myBookings = await _bookingService.searchBookings(request);

      _isLoadingBookings = false;
      notifyListeners();
    } catch (e) {
      _bookingsError = e.toString();
      _isLoadingBookings = false;
      notifyListeners();
    }
  }

  /// Load booking detail
  Future<void> loadBookingDetail(String pnr, String ref) async {
    try {
      _isLoadingDetail = true;
      _error = null;
      notifyListeners();

      _currentBookingDetail = await _bookingService.getBookingDetail(pnr, ref);

      _isLoadingDetail = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoadingDetail = false;
      notifyListeners();
    }
  }

  /// Reset state
  void reset() {
    _passengerTemplate = null;
    _isLoading = false;
    _error = null;
    _bookingResult = null;
    _myBookings = [];
    _isLoadingBookings = false;
    _bookingsError = null;
    _currentBookingDetail = null;
    _isLoadingDetail = false;
    _passengers = [];
    _contactEmail = null;
    _contactPhone = null;
    notifyListeners();
  }
  
  /// Add passenger to list
  void addPassenger(dynamic passenger) {
    _passengers.add(passenger);
    notifyListeners();
  }
  
  /// Set contact information
  void setContactInfo(String email, String phone) {
    _contactEmail = email;
    _contactPhone = phone;
    notifyListeners();
  }
}

