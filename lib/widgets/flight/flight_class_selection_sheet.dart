import 'package:flutter/material.dart';
import '../../models/flight/availability_response.dart';
import '../../models/flight/availability_flight_details_response.dart';
import '../../models/flight/availability_flight_details_request.dart';
import '../../services/flight_service.dart';
import '../../config/app_theme.dart';
import 'package:provider/provider.dart';
import '../../providers/balance_provider.dart';

/// Bottom sheet for selecting cabin class after checking availability
/// Displays available classes with pricing and baggage information
class FlightClassSelectionSheet extends StatefulWidget {
  final AvailabilityResponse availabilityResponse;
  final Function(String selectedClass, AvailabilityFlightDetailsResponse? pricingData) onClassSelected;

  const FlightClassSelectionSheet({
    super.key,
    required this.availabilityResponse,
    required this.onClassSelected,
  });

  @override
  State<FlightClassSelectionSheet> createState() => _FlightClassSelectionSheetState();
}

class _FlightClassSelectionSheetState extends State<FlightClassSelectionSheet> {
  final FlightService _flightService = FlightService();
  final Map<String, AvailabilityFlightDetailsResponse?> _classPricing = {};
  final Map<String, bool> _loadingStates = {};
  String? _selectedClass;

  @override
  void initState() {
    super.initState();
    _initializeClassData();
  }

  void _initializeClassData() {
    final classes = _getAvailableClasses();
    
    // Set first class as selected by default
    if (classes.isNotEmpty) {
      _selectedClass = classes.first;
    }

    // Initialize all classes with pricing from availability response if available
    for (var classCode in classes) {
      if (classCode == widget.availabilityResponse.singleCityPair.first.flightInfosList.first.selectedClass &&
          widget.availabilityResponse.pricedItinerary != null) {
        // Use pricing from availability response for the selected class
        _classPricing[classCode] = AvailabilityFlightDetailsResponse(
          isValid: true,
          pricedItineraries: [widget.availabilityResponse.pricedItinerary!],
          success: true,
        );
      } else {
        _loadingStates[classCode] = false;
      }
    }
    
    // Fetch pricing for all other classes automatically
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchAllPrices();
    });
  }

  /// Sequentially fetch pricing for all classes
  Future<void> _fetchAllPrices() async {
    final classes = _getAvailableClasses();
    for (var classCode in classes) {
      // Skip if already has pricing or is loading
      if (_classPricing.containsKey(classCode) || _loadingStates[classCode] == true) {
        continue;
      }
      
      // Fetch pricing
      await _fetchClassPricing(classCode);
      
      // Small delay to be nice to the API
      await Future.delayed(const Duration(milliseconds: 200));
      
      if (!mounted) return;
    }
  }

  /// Extract available classes from availability response
  List<String> _getAvailableClasses() {
    if (widget.availabilityResponse.singleCityPair.isEmpty) return [];
    if (widget.availabilityResponse.singleCityPair.first.flightInfosList.isEmpty) return [];
    return widget.availabilityResponse.singleCityPair.first.flightInfosList.first.classes;
  }

  /// Fetch pricing for a specific class
  Future<void> _fetchClassPricing(String classCode) async {
    if (_classPricing.containsKey(classCode)) return; // Already fetched
    if (_loadingStates[classCode] == true) return; // Already loading

    setState(() {
      _loadingStates[classCode] = true;
    });

    try {
      // Create a copy of the flight info with the selected class
      final flightInfo = widget.availabilityResponse.singleCityPair.first.flightInfosList.first;
      final updatedFlightInfo = FlightInfosList(
        segment: flightInfo.segment,
        classes: flightInfo.classes,
        selectedClass: classCode,
        cabinClassList: flightInfo.cabinClassList,
        selectedCabinClass: flightInfo.selectedCabinClass,
      );

      final request = AvailabilityFlightDetailsRequest(
        singleCityPair: [
          SingleCityPair(flightInfosList: [updatedFlightInfo])
        ],
        idGds: widget.availabilityResponse.idGds,
        fareSourceCode: widget.availabilityResponse.fareSourceCode,
        session: widget.availabilityResponse.session!,
      );

      final response = await _flightService.getAvailabilityFlightDetails(request);
      
      if (mounted) {
        setState(() {
          _classPricing[classCode] = response;
          _loadingStates[classCode] = false;
        });
      }
    } catch (e) {
      print('Error fetching pricing for class $classCode: $e');
      if (mounted) {
        setState(() {
          _loadingStates[classCode] = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final allClasses = _getAvailableClasses();
    
    // Filter classes: Show ONLY if it has valid pricing (No loading, no empty data)
    final visibleClasses = allClasses.where((classCode) {
      final isLoading = _loadingStates[classCode] == true;
      final hasData = _classPricing.containsKey(classCode);
      
      // User request: "sans loading je veux afficher directement qui contient le price"
      // So if it's loading or we haven't fetched it, DO NOT show it.
      if (isLoading || !hasData) return false;
      
      // If data exists, check if it has valid pricing
      final response = _classPricing[classCode];
      if (response == null || !response.success || response.pricedItineraries.isEmpty) {
        return false;
      }
      
      // Double check internal pricing structure
      final itinerary = response.pricedItineraries.first;
      if (itinerary.airItineraryPricingInfos.isEmpty) return false;
      
      return true;
    }).toList();
    
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            margin: const EdgeInsets.only(top: 8, bottom: 16),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppTheme.lightGray,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Select flight class',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                Text(
                  '${visibleClasses.length} available',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppTheme.mediumGray,
                      ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Flight classes - horizontal scroll
          SizedBox(
            height: 350,
            child: visibleClasses.isEmpty 
              ? const Center(child: Text("No classes available with pricing"))
              : ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: visibleClasses.length,
              itemBuilder: (context, index) {
                final classCode = visibleClasses[index];
                final isSelected = classCode == _selectedClass;
                final isLoading = _loadingStates[classCode] == true;
                final pricingData = _classPricing[classCode];

                return _ClassCard(
                  classCode: classCode,
                  isSelected: isSelected,
                  isLoading: isLoading,
                  pricingData: pricingData,
                  flightInfo: widget.availabilityResponse.singleCityPair.first.flightInfosList.first,
                  onTap: () {
                    setState(() {
                      _selectedClass = classCode;
                    });
                    _fetchClassPricing(classCode);
                  },
                  onSelect: () {
                    widget.onClassSelected(classCode, pricingData);
                  },
                );
              },
            ),
          ),

          const SizedBox(height: 16),

          // Continue button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _selectedClass != null
                    ? () => widget.onClassSelected(_selectedClass!, _classPricing[_selectedClass])
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.sunsetOrange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'CONTINUE WITH ${_selectedClass ?? ""}',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _ClassCard extends StatelessWidget {
  final String classCode;
  final bool isSelected;
  final bool isLoading;
  final AvailabilityFlightDetailsResponse? pricingData;
  final FlightInfosList flightInfo;
  final VoidCallback onTap;
  final VoidCallback onSelect;

  const _ClassCard({
    required this.classCode,
    required this.isSelected,
    required this.isLoading,
    required this.pricingData,
    required this.flightInfo,
    required this.onTap,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final segment = flightInfo.segment;
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 300,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppTheme.sunsetOrange : AppTheme.lightGray,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: isLoading
              ? _buildLoadingState(context)
              : _buildContent(context, segment),
        ),
      ),
    );
  }

  Widget _buildLoadingState(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(AppTheme.sunsetOrange),
        ),
        const SizedBox(height: 16),
        Text(
          'Loading pricing...',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.mediumGray,
              ),
        ),
      ],
    );
  }

  Widget _buildContent(BuildContext context, AvailabilitySegment segment) {
    final pricing = _extractPricing();
    final currency = pricing['currency'] ?? 'DZD';
    final price = pricing['price'] ?? '--';
    final cabinClass = segment.cabinClassText.isNotEmpty 
        ? segment.cabinClassText 
        : _getCabinClassFromCode(classCode);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Price header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Price
            Expanded(
              child: Consumer<BalanceProvider>(
                builder: (context, balanceProvider, child) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        balanceProvider.currency, // Use selected currency
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppTheme.mediumGray,
                            ),
                      ),
                      Text(
                        // If price is '--', keep it. Otherwise convert.
                        price == '--' ? price : balanceProvider.convertPriceString(price),
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.nearBlack,
                            ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  );
                },
              ),
            ),
            // Class badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.sunsetOrange : AppTheme.lightGray,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                classCode,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: isSelected ? Colors.white : AppTheme.nearBlack,
                    ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 4),

        // Cabin class label
        Text(
          cabinClass,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppTheme.mediumGray,
              ),
        ),

        const Divider(height: 24),

        // Seats available
        if (segment.seat != null) ...[
          Row(
            children: [
              Icon(
                Icons.airline_seat_recline_normal,
                size: 20,
                color: AppTheme.sunsetOrange,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '${segment.seat} seats available',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
        ],

        // Cabin Baggage
        Text(
          'Cabin Baggage',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppTheme.nearBlack,
              ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Icon(
              Icons.work_outline,
              size: 20,
              color: AppTheme.sunsetOrange,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Personal Item 3KG',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // Check-In Baggage
        Text(
          'Check-In Baggage',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppTheme.nearBlack,
              ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Icon(
              Icons.luggage,
              size: 20,
              color: segment.baggage != null ? AppTheme.sunsetOrange : AppTheme.mediumGray,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                segment.baggage ?? 'Not included',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: segment.baggage != null ? AppTheme.nearBlack : AppTheme.mediumGray,
                    ),
              ),
            ),
          ],
        ),

        const Spacer(),

        // Extra baggage note
        Row(
          children: [
            Icon(
              Icons.info_outline,
              size: 16,
              color: AppTheme.sunsetOrange,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Extra baggage can be added',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.sunsetOrange,
                    ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // Select button
        if (isSelected) ...[
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: onSelect,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.sunsetOrange,
                side: const BorderSide(color: AppTheme.sunsetOrange, width: 2),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'SELECT THIS CLASS',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: AppTheme.sunsetOrange,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
          ),
        ] else ...[
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: onTap,
              style: TextButton.styleFrom(
                foregroundColor: AppTheme.mediumGray,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: Text(
                'VIEW DETAILS',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: AppTheme.mediumGray,
                    ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Map<String, String> _extractPricing() {
    if (pricingData != null && pricingData!.pricedItineraries.isNotEmpty) {
      final itinerary = pricingData!.pricedItineraries.first;
      if (itinerary.airItineraryPricingInfos.isNotEmpty) {
        final pricingInfo = itinerary.airItineraryPricingInfos.first;
        return {
          'price': pricingInfo.itinTotalFare.totaleFare.toStringAsFixed(0),
          'currency': pricingInfo.itinTotalFare.totalFare.currencyCode,
        };
      }
    }
    return {
      'price': '--',
      'currency': 'DZD',
    };
  }

  String _getCabinClassFromCode(String code) {
    // Extract cabin class from code
    // Common patterns: First letter usually indicates cabin
    if (code.startsWith('F') || code.startsWith('A')) return 'First Class';
    if (code.startsWith('C') || code.startsWith('J') || code.startsWith('D')) return 'Business';
    if (code.startsWith('W') || code.startsWith('S')) return 'Premium Economy';
    return 'Economy';
  }
}
