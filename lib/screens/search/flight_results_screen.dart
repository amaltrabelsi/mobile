import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/flight_search_provider.dart';
import '../../config/app_theme.dart';
import '../../widgets/flight/flight_card_widget.dart';
import '../../widgets/loading/shimmer_loading.dart';
import '../details/flight_detail_screen.dart';
import '../../widgets/flight/filter_modal.dart';
import '../../utils/airline_logos.dart';
import '../../widgets/common/animated_background.dart';
import '../../widgets/flight/flight_class_selection_sheet.dart';
import '../../models/flight/flight.dart';
import '../../models/flight/availability_response.dart';
import '../../providers/balance_provider.dart';

class FlightResultsScreen extends StatelessWidget {
  const FlightResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Flights'),
        actions: [
          Consumer<BalanceProvider>(
            builder: (context, balanceProvider, child) {
              return PopupMenuButton<String>(
                onSelected: (value) => balanceProvider.setCurrency(value),
                itemBuilder: (context) {
                  return BalanceProvider.supportedCurrencies.map((currency) {
                    return PopupMenuItem<String>(
                      value: currency,
                      child: Text(
                        currency,
                        style: TextStyle(
                          color: balanceProvider.currency == currency 
                              ? AppTheme.primaryBlue 
                              : Colors.black87,
                          fontWeight: balanceProvider.currency == currency 
                              ? FontWeight.bold 
                              : FontWeight.normal,
                        ),
                      ),
                    );
                  }).toList();
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Text(
                        balanceProvider.currency,
                        style: const TextStyle(
                          color: AppTheme.primaryBlue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Icon(
                        Icons.arrow_drop_down,
                        color: AppTheme.primaryBlue,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.sort, color: AppTheme.primaryBlue),
            onSelected: (value) {
              _sortFlights(context, value);
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'price_low',
                child: Text('Price: Low to High'),
              ),
              const PopupMenuItem(
                value: 'price_high',
                child: Text('Price: High to Low'),
              ),
              const PopupMenuItem(
                value: 'duration',
                child: Text('Duration'),
              ),
              const PopupMenuItem(
                value: 'departure',
                child: Text('Departure Time'),
              ),
            ],
          ),
        ],
      ),
      body: Consumer<FlightSearchProvider>(
        builder: (context, provider, child) {
          if (provider.isSearching) {
            return const ShimmerLoading();
          }

          if (provider.searchError != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 64,
                    color: AppTheme.error,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    provider.searchError!,
                    style: Theme.of(context).textTheme.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      // Retry search
                      Navigator.pop(context);
                    },
                    child: const Text('Back to Search'),
                  ),
                ],
              ),
            );
          }

          if (provider.searchResults.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.flight_takeoff,
                    size: 64,
                    color: AppTheme.darkGray,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No flights found',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  const Text('Try adjusting your search criteria'),
                ],
              ),
            );
          }

          return Column(
            children: [
              // Summary Bar & Sort
              Container(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                color: Colors.white,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${provider.searchResults.length} flights found',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppTheme.nearBlack,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    PopupMenuButton<String>(
                      onSelected: (value) => _sortFlights(context, value),
                      itemBuilder: (context) => [
                        const PopupMenuItem(value: 'price_low', child: Text('Price: Low to High')),
                        const PopupMenuItem(value: 'price_high', child: Text('Price: High to Low')),
                        const PopupMenuItem(value: 'duration', child: Text('Duration')),
                        const PopupMenuItem(value: 'departure', child: Text('Departure Time')),
                      ],
                      child: Row(
                        children: [
                          Text(
                            'Sort',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppTheme.primaryBlue,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Icon(Icons.keyboard_arrow_down, color: AppTheme.primaryBlue),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              // Filter Chips
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                color: Colors.white,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip(context, 'Stops', Icons.stop_circle_outlined),
                      _buildFilterChip(context, 'Airlines', Icons.airlines),
                      _buildFilterChip(context, 'Price', Icons.attach_money),
                      _buildFilterChip(context, 'Times', Icons.access_time),
                    ],
                  ),
                ),
              ),

              // Results List
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: provider.searchResults.length,
                  itemBuilder: (context, index) {
                    final flight = provider.searchResults[index];
                    return FlightCardWidget(
                      flight: flight,
                      onTap: () => _handleFlightSelection(context, provider, flight),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _sortFlights(BuildContext context, String sortType) {
    final provider = Provider.of<FlightSearchProvider>(context, listen: false);
    provider.sortResults(sortType);
  }

  Widget _buildFilterChip(BuildContext context, String label, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Row(
          children: [
            Icon(icon, size: 16, color: AppTheme.darkGray),
            const SizedBox(width: 4),
            Text(label),
          ],
        ),
        onSelected: (bool value) {
          _showFilterOptions(context, label);
        },
        backgroundColor: AppTheme.lightGray,
        labelStyle: const TextStyle(color: AppTheme.nearBlack),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: Colors.transparent),
        ),
      ),
    );
  }

  void _showFilterOptions(BuildContext context, String filterType) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => FilterModal(filterType: filterType),
    );
  }

  /// Handle flight selection with class selection flow
  /// Following the API flow diagram:
  /// 1. Select flight
  /// 2. Check availability (AVAILABILITY-API)
  /// 3. Show class selection sheet
  /// 4. Get flight details for selected class (FLIGHT DETAILS API)
  /// 5. Navigate to FlightDetailScreen
  void _handleFlightSelection(
    BuildContext context,
    FlightSearchProvider provider,
    Flight flight,
  ) async {
    // Step 1: Select the flight
    provider.selectFlight(flight);

    // Show loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(),
      ),
    );

    // Step 2: Check availability (AVAILABILITY-API)
    final isAvailable = await provider.checkSelectedFlightAvailability();

    // Close loading dialog
    if (context.mounted) {
      Navigator.pop(context);
    }

    if (!isAvailable) {
      // Show error if availability check failed
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              provider.availabilityError ?? 'Flight is no longer available',
            ),
            backgroundColor: AppTheme.error,
          ),
        );
      }
      return;
    }

    // Step 3: Show class selection bottom sheet
    if (context.mounted && provider.availabilityResponse != null) {
      await showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) => FlightClassSelectionSheet(
          availabilityResponse: provider.availabilityResponse!,
          onClassSelected: (selectedClass, pricingData) async {
            // Close bottom sheet
            Navigator.pop(context);

            // Create FlightInfosList with selected class
            final flightInfo = provider.availabilityResponse!.singleCityPair.first.flightInfosList.first;

            final updatedFlightInfo = FlightInfosList(
              segment: flightInfo.segment,
              classes: flightInfo.classes,
              selectedClass: selectedClass,
              cabinClassList: flightInfo.cabinClassList,
              selectedCabinClass: selectedClass, // Use the raw code e.g. "C9"
            );

            // Select class
            provider.selectClass(updatedFlightInfo);

            // OPTIMIZATION: If we already have the pricing data from the sheet, use it!
            if (pricingData != null && pricingData.success) {
               provider.setSelectedClassDetails(pricingData);
               
               // Navigate immediately
               if (context.mounted) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (ctx) => const FlightDetailScreen(),
                    ),
                  );
               }
               return;
            }

            // Fallback: If no data passed, load it from API
            // Show loading
            if (context.mounted) {
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (ctx) => const Center(
                  child: CircularProgressIndicator(),
                ),
              );
            }

            print('Loading class details for $selectedClass...');
            // Step 4: Load class details (FLIGHT DETAILS API)
            final detailsLoaded = await provider.loadClassDetails();
            print('Class details loaded: $detailsLoaded');

            // Close loading
            if (context.mounted && Navigator.canPop(context)) {
              Navigator.pop(context);
            }

            if (!detailsLoaded || provider.selectedClassDetails == null) {
              // Show error
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Failed to load class details. Please try again.'),
                    backgroundColor: AppTheme.error,
                  ),
                );
              }
              return;
            }

            // Step 5: Navigate to flight detail screen
            if (context.mounted) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (ctx) => const FlightDetailScreen(),
                ),
              );
            }
          },
        ),
      );
    }
  }
}
