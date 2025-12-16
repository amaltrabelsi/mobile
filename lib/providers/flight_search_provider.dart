import 'package:flutter/material.dart';
import 'dart:math';
import '../models/flight/search_request.dart';
import '../models/flight/search_response.dart';
import '../models/flight/flight.dart';
import '../models/flight/fare_rules.dart';
import '../models/flight/flight_detail.dart';
import '../models/flight/reprice_response.dart' as price_resp;
import '../models/flight/multi_destination_itinerary.dart';
import '../models/flight/flight_search_model.dart';
import '../models/flight/availability_flight_details_request.dart';
import '../models/flight/availability_response.dart';
import '../models/flight/availability_flight_details_response.dart' as avail_details;
import '../services/flight_service.dart';
import '../utils/constants.dart';

class FlightSearchProvider with ChangeNotifier {
  final FlightService _flightService = FlightService();
  
  // Search parameters
  String? _origin;
  String? _destination;
  DateTime? _departureDate;
  DateTime? _returnDate;
  int _tripType = AppConstants.oneWay;
  String _cabinClass = AppConstants.economyClass;
  int _adults = 1;
  int _children = 0;
  int _infants = 0;
  bool _calendarSearch = false;
  String? _refundableOption;
  List<String>? _preferredAirlines;
  
  // Multi-city parameters
  List<Map<String, dynamic>>? _multiCityLegs;
  
  // Search results
  List<Flight> _searchResults = [];
  List<Flight> _allSearchResults = []; // Store original results for filtering
  bool _isSearching = false;
  String? _searchError;
  
  // Filter parameters
  List<int>? _filterStops;
  double? _filterMinPrice;
  double? _filterMaxPrice;
  List<String>? _filterAirlines;
  
  // Selected flight
  Flight? _selectedFlight;
  FareRulesResponse? _fareRules;
  bool _isLoadingFareRules = false;

  // Details & Availability
  FlightDetail? _flightDetail;
  AvailabilityResponse? _availabilityResponse;
  String? _availabilityError;
  MultiDestinationItinerary? _selectedMultiItinerary;
  
  // Class selection states
  // Class selection states
  // Class selection states
  FlightInfosList? _selectedClassInfo;
  avail_details.AvailabilityFlightDetailsResponse? _selectedClassDetails;
  price_resp.RepriceResponse? _repriceResponse;


  // Booking Flow State
  String? _validFareSourceCode;
  String? _repriceError;
  
  // Getters - Search parameters
  
  // Getters - Search parameters

  String? get origin => _origin;
  String? get destination => _destination;
  DateTime? get departureDate => _departureDate;
  DateTime? get returnDate => _returnDate;
  int get tripType => _tripType;
  String get cabinClass => _cabinClass;
  int get adults => _adults;
  int get children => _children;
  int get infants => _infants;
  bool get calendarSearch => _calendarSearch;
  List<Map<String, dynamic>>? get multiCityLegs => _multiCityLegs;
  
  // Getters - Results
  List<Flight> get searchResults => _searchResults;
  bool get isSearching => _isSearching;
  String? get searchError => _searchError;
  Flight? get selectedFlight => _selectedFlight;
  FareRulesResponse? get fareRules => _fareRules;
  bool get isLoadingFareRules => _isLoadingFareRules;

  FlightDetail? get flightDetail => _flightDetail;
  AvailabilityResponse? get availabilityResponse => _availabilityResponse;
  String? get availabilityError => _availabilityError;
  MultiDestinationItinerary? get selectedMultiItinerary => _selectedMultiItinerary;
  FlightInfosList? get selectedClassInfo => _selectedClassInfo;

  avail_details.AvailabilityFlightDetailsResponse? get selectedClassDetails => _selectedClassDetails;
  price_resp.RepriceResponse? get repriceResponse => _repriceResponse;
  String? get repriceError => _repriceError;


  
  List<MultiDestinationItinerary> get multiDestinationItineraries {
    if (_tripType != AppConstants.multiCity) return [];
    return _searchResults.map((f) => MultiDestinationItinerary.fromFlight(f)).toList();
  }

  bool get isMultiDestinationSearch => _tripType == AppConstants.multiCity;
  
  // Getters - Filters
  List<int>? get filterStops => _filterStops;
  double? get filterMinPrice => _filterMinPrice;
  double? get filterMaxPrice => _filterMaxPrice;
  List<String>? get filterAirlines => _filterAirlines;
  
  int get totalPassengers => _adults + _children + _infants;
  
  // Helper getters for filters
  List<String> get availableAirlines {
    final airlines = <String>{};
    for (var flight in _allSearchResults) {
      airlines.add(flight.airline);
    }
    return airlines.toList()..sort();
  }

  double get minPriceInResults {
    if (_allSearchResults.isEmpty) return 0;
    return _allSearchResults.map((f) => f.price.value).reduce(min);
  }

  double get maxPriceInResults {
    if (_allSearchResults.isEmpty) return 1000;
    return _allSearchResults.map((f) => f.price.value).reduce(max);
  }
  
  // Setters - Search parameters
  void setOrigin(String? value) {
    _origin = value;
    notifyListeners();
  }
  
  void setDestination(String? value) {
    _destination = value;
    notifyListeners();
  }
  
  void setDepartureDate(DateTime? date) {
    _departureDate = date;
    notifyListeners();
  }
  
  void setReturnDate(DateTime? date) {
    _returnDate = date;
    notifyListeners();
  }
  
  void setTripType(int type) {
    _tripType = type;
    notifyListeners();
  }
  
  void setCabinClass(String className) {
    _cabinClass = className;
    notifyListeners();
  }
  
  void setAdults(int count) {
    _adults = count;
    notifyListeners();
  }
  
  void setChildren(int count) {
    _children = count;
    notifyListeners();
  }
  
  void setInfants(int count) {
    _infants = count;
    notifyListeners();
  }
  
  void setCalendarSearch(bool value) {
    _calendarSearch = value;
    notifyListeners();
  }
  
  void setRefundableOption(String? option) {
    _refundableOption = option;
    notifyListeners();
  }
  
  void setPreferredAirlines(List<String>? airlines) {
    _preferredAirlines = airlines;
    notifyListeners();
  }
  
  void setMultiCityLegs(List<Map<String, dynamic>>? legs) {
    _multiCityLegs = legs;
    notifyListeners();
  }
  
  // Setters - Filters
  void setFilterStops(List<int>? stops) {
    _filterStops = stops;
    applyFilters();
  }
  
  void setFilterPriceRange(double? min, double? max) {
    _filterMinPrice = min;
    _filterMaxPrice = max;
    applyFilters();
  }
  
  void setFilterAirlines(List<String>? airlines) {
    _filterAirlines = airlines;
    applyFilters();
  }
  
  void clearFilters() {
    _filterStops = null;
    _filterMinPrice = null;
    _filterMaxPrice = null;
    _filterAirlines = null;
    applyFilters();
  }

  /// Apply filters to search results
  void applyFilters() {
    if (_allSearchResults.isEmpty) return;
    
    _searchResults = _allSearchResults.where((flight) {
      // Filter by stops
      if (_filterStops != null && _filterStops!.isNotEmpty) {
        int maxStops = 0;
        for (var leg in flight.originDestinationOptions) {
           int stops = int.tryParse(leg.nbStop) ?? 0;
           if (stops > maxStops) maxStops = stops;
        }
        // If filter contains the max stops of this flight, keep it
        // e.g. if filter is [0] (Direct), keep flights with maxStops 0
        if (!_filterStops!.contains(maxStops)) return false;
      }

      // Filter by price
      if (_filterMinPrice != null && flight.price.value < _filterMinPrice!) return false;
      if (_filterMaxPrice != null && flight.price.value > _filterMaxPrice!) return false;

      // Filter by airline
      if (_filterAirlines != null && _filterAirlines!.isNotEmpty) {
        if (!_filterAirlines!.contains(flight.airline)) return false;
      }

      return true;
    }).toList();
    
    notifyListeners();
  }
  
  /// Search flights
  Future<void> searchFlights() async {
    if (!_validateSearch()) return;
    
    _isSearching = true;
    _searchError = null;
    _searchResults = [];
    _allSearchResults = [];
    notifyListeners();
    
    try {
      final request = _buildSearchRequest();
      final List<SearchResponse> responses = await _flightService.searchFlights(request);
      
      // Extract all flights from all responses
      _searchResults = [];
      for (final response in responses) {
        if (response.hasFlights) {
          _searchResults.addAll(response.flights!);
        }
        if (response.hasErrors) {
          _searchError = response.errorMessage;
        }
      }
      
      _allSearchResults = List.from(_searchResults);
      
      if (_searchResults.isEmpty && _searchError == null) {
        _searchError = 'No flights found for your search criteria';
      }
      
      _isSearching = false;
      notifyListeners();
    } catch (e) {
      _searchError = 'Search error: $e';
      _isSearching = false;
      notifyListeners();
    }
  }
  
  /// Validate search parameters
  bool _validateSearch() {
    if (_tripType == AppConstants.multiCity) {
      if (_multiCityLegs == null || _multiCityLegs!.length < 2) {
        _searchError = 'Please add at least 2 legs for multi-city search';
        notifyListeners();
        return false;
      }
    } else {
      if (_origin == null || _destination == null) {
        _searchError = 'Please select origin and destination';
        notifyListeners();
        return false;
      }
      if (_departureDate == null) {
        _searchError = 'Please select departure date';
        notifyListeners();
        return false;
      }
      if (_tripType == AppConstants.roundTrip && _returnDate == null) {
        _searchError = 'Please select return date for round trip';
        notifyListeners();
        return false;
      }
    }
    
    if (_adults < 1) {
      _searchError = 'At least 1 adult is required';
      notifyListeners();
      return false;
    }
    
    return true;
  }
  
  /// Build search request from current parameters
  SearchRequest _buildSearchRequest() {
    if (_tripType == AppConstants.multiCity && _multiCityLegs != null) {
      return _buildMultiCityRequest();
    }
    
    return SearchRequest(
      departVol1: _origin,
      destinationVol1: _destination,
      departleVol1: _departureDate != null
          ? _formatDate(_departureDate!)
          : null,
      retourleVol1: _returnDate != null && _tripType == AppConstants.roundTrip
          ? _formatDate(_returnDate!)
          : null,
      classe: _cabinClass,
      qteADT: _adults,
      qteCHD: _children,
      qteINF: _infants,
      typeSearch: _tripType,
      calender: _calendarSearch,
      refundable: _refundableOption,
      preferredAirlines: _preferredAirlines,
      typGds: const ['G', 'L'],
    );
  }
  
  /// Build multi-city search request
  SearchRequest _buildMultiCityRequest() {
    final legs = _multiCityLegs!;
    
    return SearchRequest(
      departVol1: legs.length > 0 ? legs[0]['origin'] : null,
      destinationVol1: legs.length > 0 ? legs[0]['destination'] : null,
      departleVol1: legs.length > 0 ? _formatDate(legs[0]['date']) : null,
      
      departVol2: legs.length > 1 ? legs[1]['origin'] : null,
      destinationVol2: legs.length > 1 ? legs[1]['destination'] : null,
      departleVol2: legs.length > 1 ? _formatDate(legs[1]['date']) : null,
      
      departVol3: legs.length > 2 ? legs[2]['origin'] : null,
      destinationVol3: legs.length > 2 ? legs[2]['destination'] : null,
      departleVol3: legs.length > 2 ? _formatDate(legs[2]['date']) : null,
      
      departVol4: legs.length > 3 ? legs[3]['origin'] : null,
      destinationVol4: legs.length > 3 ? legs[3]['destination'] : null,
      departleVol4: legs.length > 3 ? _formatDate(legs[3]['date']) : null,
      
      departVol5: legs.length > 4 ? legs[4]['origin'] : null,
      destinationVol5: legs.length > 4 ? legs[4]['destination'] : null,
      departleVol5: legs.length > 4 ? _formatDate(legs[4]['date']) : null,
      
      classe: _cabinClass,
      qteADT: _adults,
      qteCHD: _children,
      qteINF: _infants,
      typeSearch: AppConstants.multiCity,
      calender: false,
      refundable: _refundableOption,
      preferredAirlines: _preferredAirlines,
      typGds: const ['G', 'L'],
    );
  }
  
  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
  
  /// Select a flight
  void selectFlight(Flight flight) {
    _selectedFlight = flight;
    _validFareSourceCode = flight.fareSourceCode; // Initialize with search result code
    _fareRules = null;
    notifyListeners();
  }

  String get validFareSourceCode => _validFareSourceCode ?? _selectedFlight?.fareSourceCode ?? '';
  
  /// Load fare rules for selected flight
  Future<void> loadFareRules() async {
    if (_selectedFlight == null) return;
    
    _isLoadingFareRules = true;
    notifyListeners();
    
    try {
      _fareRules = await _flightService.getFareRules(_selectedFlight!.fareSourceCode);
      _isLoadingFareRules = false;
      notifyListeners();
    } catch (e) {
      _isLoadingFareRules = false;
      notifyListeners();
    }
  }
  
  // Availability and Reprice states
  bool _isCheckingAvailability = false;
  bool get isCheckingAvailability => _isCheckingAvailability;
  
  bool _isRepricing = false;
  bool get isRepricing => _isRepricing;

  /// Check availability for selected flight
  Future<bool> checkSelectedFlightAvailability() async {
    if (_selectedFlight == null) return false;
    
    _isCheckingAvailability = true;
    _availabilityError = null;
    notifyListeners();
    
    try {
      final request = _buildSearchRequest();
      final result = await _flightService.checkAvailability(
        _selectedFlight!.fareSourceCode,
        request,
      );
      
      _isCheckingAvailability = false;
      
      if (result != null) {
        if (!result.success) {
           _availabilityError = result.errors?.firstOrNull?.message ?? "Flight is no longer available";
           notifyListeners();
           return false;
        }
        
        // CRITICAL FIX: Store the response so verifyAvailability can use it
        _availabilityResponse = result;
        if (result.fareSourceCode.isNotEmpty) {
          _validFareSourceCode = result.fareSourceCode; // Update code from Availability
        }
        notifyListeners();
        return true;
      } else {
        _availabilityError = "Failed to check availability";
        notifyListeners();
        return false;
      }
    } catch (e) {
      _isCheckingAvailability = false;
      _availabilityError = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Reprice selected flight
  /// Returns null if failed, or the new price amount if successful
  Future<double?> repriceSelectedFlight() async {
    if (_selectedFlight == null) return null;
    
    _isRepricing = true;
    _repriceError = null;
    notifyListeners();
    
    try {
      final dynamic result = await _flightService.repriceTicket(_selectedFlight!.fareSourceCode);
      
      _isRepricing = false;
      notifyListeners();
      
      // Normalize access whether result is a Map or a typed RepriceResponse
      if (result == null) {
        return _selectedFlight!.price.value;
      }
      
      // Store full response if Typed
      if (result is price_resp.RepriceResponse) {
        _repriceResponse = result;
      }

      dynamic pricedItinerary;
      if (result is Map) {
        pricedItinerary = result['pricedItinerary'];
      } else if (result is price_resp.RepriceResponse) {
        pricedItinerary = result.pricedItineraries.isNotEmpty 
            ? result.pricedItineraries.first 
            : null;
      } else {
        try {
          pricedItinerary = (result as dynamic).pricedItinerary;
        } catch (_) {
          pricedItinerary = null;
        }
      }

      if (pricedItinerary != null) {
        // Update validFareSourceCode from reprice result if available
        if (pricedItinerary is! Map) {
             try {
                final code = (pricedItinerary as dynamic).fareSourceCode;
                if (code != null && code.toString().isNotEmpty) {
                   _validFareSourceCode = code.toString();
                }
             } catch (_) {}
        } else {
             final code = pricedItinerary['fareSourceCode'];
             if (code != null && code.toString().isNotEmpty) {
                _validFareSourceCode = code.toString();
             }
        }

        dynamic pricingInfo;
        if (pricedItinerary is Map) {
          pricingInfo = pricedItinerary['airItineraryPricingInfo'];
          if (pricingInfo != null && pricingInfo['itinTotalFare'] != null) {
            final totalFare = pricingInfo['itinTotalFare']['totalFare'];
            final amount = totalFare != null ? totalFare['amount'] : null;
            if (amount != null) {
              return amount is int ? amount.toDouble() : double.tryParse(amount.toString());
            }
          }
        } else {
          try {
            pricingInfo = (pricedItinerary as dynamic).airItineraryPricingInfo;
            final itinTotalFare = pricingInfo?.itinTotalFare ?? (pricingInfo is Map ? pricingInfo['itinTotalFare'] : null);
            final totalFare = itinTotalFare?.totalFare ?? (itinTotalFare is Map ? itinTotalFare['totalFare'] : null);
            final amount = totalFare?.amount ?? (totalFare is Map ? totalFare['amount'] : null);
            if (amount != null) {
              return amount is int ? amount.toDouble() : double.tryParse(amount.toString());
            }
          } catch (e) {
            print('Error parsing reprice response: $e');
          }
        }
      }
      
      // If we couldn't parse the new price but the call succeeded, 
      // return the current price as a fallback/confirmation
      return _selectedFlight!.price.value;
    } catch (e) {
      _isRepricing = false;
      _repriceError = e.toString();
      notifyListeners();
      return null;
    }
  }

  /// Clear search results
  void clearResults() {
    _searchResults = [];
    _selectedFlight = null;
    _searchError = null;
    _fareRules = null;
    notifyListeners();
  }
  
  /// Reset all search parameters
  void reset() {
    _origin = null;
    _destination = null;
    _departureDate = null;
    _returnDate = null;
    _tripType = AppConstants.oneWay;
    _cabinClass = AppConstants.economyClass;
    _adults = 1;
    _children = 0;
    _infants = 0;
    _calendarSearch = false;
    _refundableOption = null;
    _preferredAirlines = null;
    _multiCityLegs = null;
    clearResults();
  }

  /// Sort search results
  void sortResults(String criteria) {
    if (_searchResults.isEmpty) return;

    switch (criteria) {
      case 'price_low':
        _searchResults.sort((a, b) => a.price.value.compareTo(b.price.value));
        break;
      case 'price_high':
        _searchResults.sort((a, b) => b.price.value.compareTo(a.price.value));
        break;
      case 'duration':
        _searchResults.sort((a, b) {
          if (a.originDestinationOptions.isEmpty || b.originDestinationOptions.isEmpty) return 0;
          final durA = _parseDuration(a.originDestinationOptions.first.totalTime);
          final durB = _parseDuration(b.originDestinationOptions.first.totalTime);
          return durA.compareTo(durB);
        });
        break;
      case 'departure':
        _searchResults.sort((a, b) {
          if (a.originDestinationOptions.isEmpty || b.originDestinationOptions.isEmpty) return 0;
          final dateA = _parseDateTime(
            a.originDestinationOptions.first.departureDate,
            a.originDestinationOptions.first.departureTime
          );
          final dateB = _parseDateTime(
            b.originDestinationOptions.first.departureDate,
            b.originDestinationOptions.first.departureTime
          );
          return dateA.compareTo(dateB);
        });
        break;
    }
    notifyListeners();
  }

  int _parseDuration(String duration) {
    try {
      // Expected format: "02h30" or "2h 30m"
      String clean = duration.toLowerCase().replaceAll(' ', '');
      if (clean.contains('h')) {
        final parts = clean.split('h');
        final h = int.tryParse(parts[0]) ?? 0;
        final m = parts.length > 1 ? (int.tryParse(parts[1].replaceAll('m', '')) ?? 0) : 0;
        return h * 60 + m;
      }
      return 0;
    } catch (e) {
      return 0;
    }
  }

  DateTime _parseDateTime(String date, String time) {
    try {
      // Try standard ISO format first
      return DateTime.parse('$date $time');
    } catch (e) {
      // Fallback for other formats if needed
      return DateTime.now();
    }
  }

  Future<void> loadFlightDetail(String fareSourceCode) async {
    _flightDetail = null;
    notifyListeners();
    try {
      _flightDetail = await _flightService.getFlightDetails(fareSourceCode);
      notifyListeners();
    } catch (e) {
      print('Error loading flight details: $e');
      notifyListeners();
    }
  }

  Future<void> checkFlightAvailability(String fareSourceCode, FlightSearchModel searchModel) async {
    _availabilityResponse = null;
    _availabilityError = null;
    notifyListeners();
    try {
      _availabilityResponse = await _flightService.checkAvailability(fareSourceCode, searchModel);
      if (_availabilityResponse == null || !_availabilityResponse!.success) {
         _availabilityError = _availabilityResponse?.errors?.firstOrNull?.message ?? "Availability check failed";
      }
      notifyListeners();
    } catch (e) {
      _availabilityError = e.toString();
      notifyListeners();
    }
  }

  /// Verify availability and fetch details (Step 6 of workflow)
  /// Returns true if availability check passes.
  Future<bool> verifyAvailability() async {
    if (_selectedFlight == null) return false;
    
    // 1. Check basic availability
    final isAvailable = await checkSelectedFlightAvailability();
    if (!isAvailable || _availabilityResponse == null) {
      return false;
    }

    // 2. Fetch detailed availability info (Step 6 part 2)
    if (_availabilityResponse!.session != null) {
      try {
        final request = AvailabilityFlightDetailsRequest(
          singleCityPair: _availabilityResponse!.singleCityPair,
          idGds: _availabilityResponse!.idGds,
          fareSourceCode: _availabilityResponse!.fareSourceCode,
          session: _availabilityResponse!.session!,
        );

        await _flightService.getAvailabilityFlightDetails(request);
      } catch (e) {
        print('Warning: Failed to fetch detailed availability: $e');
      }
    }

    return true;
  }

  void clearAvailability() {
    _availabilityResponse = null;
    _availabilityError = null;
    notifyListeners();
  }

  void selectMultiItinerary(MultiDestinationItinerary itinerary) {
    _selectedMultiItinerary = itinerary;
    notifyListeners();
  }

  FlightSearchModel buildFlightSearchModel({Flight? flight, MultiDestinationItinerary? itinerary}) {
     // Return a search request based on the current search parameters
     // This is used to re-validate availability
     return _buildSearchRequest();
  }

  /// Select a cabin class from availability results
  /// This stores the selected class and prepares for loading details
  void selectClass(FlightInfosList classInfo) {
    _selectedClassInfo = classInfo;
    _selectedClassDetails = null;
    notifyListeners();
  }

  /// Manually set class details (optimization to avoid re-fetching)
  void setSelectedClassDetails(avail_details.AvailabilityFlightDetailsResponse details) {
    _selectedClassDetails = details;
    if (_selectedClassDetails != null && _selectedClassDetails!.success) {
      _syncFlightDetailFromClassDetails();
    }
    notifyListeners();
  }

  /// Load detailed flight information for selected class
  /// This calls the availability flight details API
  Future<bool> loadClassDetails() async {
    if (_availabilityResponse == null || _selectedClassInfo == null) {
      return false;
    }

    try {
      // Build request with selected class info
      final request = AvailabilityFlightDetailsRequest(
        singleCityPair: [
          SingleCityPair(
            flightInfosList: [_selectedClassInfo!],
          ),
        ],
        idGds: _availabilityResponse!.idGds,
        fareSourceCode: _availabilityResponse!.fareSourceCode,
        session: _availabilityResponse!.session!,
      );

      _selectedClassDetails = await _flightService.getAvailabilityFlightDetails(request);
      
      if (_selectedClassDetails != null && _selectedClassDetails!.success) {
        // Synchronize with flightDetail for FlightDetailScreen
        _syncFlightDetailFromClassDetails();
        notifyListeners();
        return true;
      }
      
      return false;
    } catch (e) {
      print('Error loading class details: $e');
      return false;
    }
  }

  /// Synchronize selected class details to flightDetail format
  /// This allows FlightDetailScreen to use the selected class data
  void _syncFlightDetailFromClassDetails() {
    if (_selectedClassDetails == null || _selectedClassDetails!.pricedItineraries.isEmpty) {
      return;
    }

    try {
      final pricedItinerary = _selectedClassDetails!.pricedItineraries.first;
      final segments = pricedItinerary.originDestinationOptions.first.flightSegment;
      
      // Convert FlightSegmentDetail to SegmentDetail format
      final convertedSegments = segments.map((seg) {
        return SegmentDetail(
          departureAirport: '${seg.departureAirportLocationCode} - ${seg.departureAirportLocation}',
          arrivalAirport: '${seg.arrivalAirportLocationCode} - ${seg.arrivalAirportLocation}',
          departureTime: seg.departureTimeModel,
          arrivalTime: seg.arrivalTimeModel,
          departureDate: seg.departureDateTime, // Use ISO datetime instead of corrupted model
          arrivalDate: seg.arrivalDateTime,     // Use ISO datetime instead of corrupted model
          flightDuration: seg.fligthDuration.isNotEmpty 
            ? seg.fligthDuration 
            : (seg.journeyDuration > 0 
                ? '${seg.journeyDuration ~/ 60}h ${seg.journeyDuration % 60}m' 
                : ''),
          airline: seg.marketingAirline,
          airlineCode: seg.marketingAirlineCode,
          flightNum: seg.flightNumber,
          classCabin: _selectedClassInfo?.selectedCabinClass.isNotEmpty == true 
              ? _getCabinClassName(_selectedClassInfo!.selectedCabinClass) 
              : (seg.cabinClassText.isNotEmpty 
                  ? seg.cabinClassText 
                  : (pricedItinerary.cabinClass.isNotEmpty ? pricedItinerary.cabinClass : 'Economy')),
          stopOverTime: '', // Layover info not in this structure
        );
      }).toList();

      // Create OriginDestinationOption
      final originDestOption = OriginDestinationOption(segments: convertedSegments);

      // Update flightDetail for FlightDetailScreen
      _flightDetail = FlightDetail(
        success: true,
        originDestinationOptions: [originDestOption],
      );
    } catch (e) {
      print('Error syncing flight detail: $e');
    }
  }



  /// Clear class selection state
  void clearClassSelection() {
    _selectedClassInfo = null;
    _selectedClassDetails = null;
    _repriceResponse = null;
    _repriceError = null;
    notifyListeners();
  }
  String _getCabinClassName(String code) {
    // If it's already a full name (longer than 2 chars), return it
    if (code.length > 2) return code;
    
    String cabin;
    if (code.startsWith('F') || code.startsWith('A')) {
      cabin = 'First Class';
    } else if (code.startsWith('C') || code.startsWith('J') || code.startsWith('D')) {
      cabin = 'Business';
    } else if (code.startsWith('W') || code.startsWith('S')) {
      cabin = 'Premium Economy';
    } else {
      cabin = 'Economy';
    }
    
    return '$code ($cabin)'; 
  }
}

