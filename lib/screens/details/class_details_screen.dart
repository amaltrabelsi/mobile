import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/flight/availability_flight_details_response.dart';
import '../../providers/flight_search_provider.dart';
import '../../config/app_theme.dart';
import '../../widgets/airline_logo_widget.dart';
import '../booking/passenger_info_screen.dart';

/// Screen displaying detailed information about selected cabin class
/// Shows flight details, pricing, baggage allowance, and terms
class ClassDetailsScreen extends StatelessWidget {
  final AvailabilityFlightDetailsResponse flightDetails;

  const ClassDetailsScreen({
    super.key,
    required this.flightDetails,
  });

  @override
  Widget build(BuildContext context) {
    if (flightDetails.pricedItineraries.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Flight Details')),
        body: const Center(child: Text('No flight details available')),
      );
    }

    final itinerary = flightDetails.pricedItineraries.first;
    final pricing = itinerary.airItineraryPricingInfos.first;
    final segments = itinerary.originDestinationOptions.first.flightSegment;

    return Scaffold(
      backgroundColor: AppTheme.lightGray,
      appBar: AppBar(
        title: const Text('Flight details'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppTheme.nearBlack,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Route header
                  _buildRouteHeader(context, segments),

                  const SizedBox(height: 16),

                  // Flight timeline
                  _buildFlightTimeline(context, segments),

                  const SizedBox(height: 16),

                  // Selected flight option card
                  _buildSelectedOptionCard(context, itinerary, pricing),

                  const SizedBox(height: 100), // Space for bottom buttons
                ],
              ),
            ),
          ),

          // Bottom buttons
          _buildBottomButtons(context),
        ],
      ),
    );
  }

  Widget _buildRouteHeader(BuildContext context, List<FlightSegmentDetail> segments) {
    if (segments.isEmpty) return const SizedBox();

    final firstSegment = segments.first;
    final lastSegment = segments.last;
    final date = _formatDate(firstSegment.departureDateModel);

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '${firstSegment.departureAirportLocationCode} ',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const Icon(Icons.arrow_forward, size: 20),
          Text(
            ' ${lastSegment.arrivalAirportLocationCode}',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(width: 8),
          Text(
            date,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.mediumGray,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildFlightTimeline(BuildContext context, List<FlightSegmentDetail> segments) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          for (int i = 0; i < segments.length; i++) ...[
            _buildSegmentRow(context, segments[i]),
            if (i < segments.length - 1) ...[
              const SizedBox(height: 20),
              _buildLayoverIndicator(context),
              const SizedBox(height: 20),
            ],
          ],
        ],
      ),
    );
  }

  Widget _buildSegmentRow(BuildContext context, FlightSegmentDetail segment) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Timeline
        Column(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: const BoxDecoration(
                color: AppTheme.sunsetOrange,
                shape: BoxShape.circle,
              ),
            ),
            Container(
              width: 2,
              height: 60,
              color: AppTheme.sunsetOrange,
            ),
            Container(
              width: 12,
              height: 12,
              decoration: const BoxDecoration(
                color: AppTheme.sunsetOrange,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),

        const SizedBox(width: 16),

        // Flight details
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Departure
              Row(
                children: [
                  Text(
                    segment.departureTimeModel,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const Spacer(),
                  Text(
                    'Duration: ${segment.fligthDuration.isEmpty ? "N/A" : segment.fligthDuration}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.mediumGray,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                segment.departureAirportLocation,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.mediumGray,
                    ),
              ),
              Text(
                '${_formatDate(segment.departureDateModel)}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.mediumGray,
                    ),
              ),

              const SizedBox(height: 12),

              // Airline info
              Row(
                children: [
                  AirlineLogoWidget(
                    airline: segment.marketingAirlineCode,
                    size: 24,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${segment.marketingAirline}, ${segment.marketingAirlineCode}-${segment.flightNumber}',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        if (segment.baggage != null)
                          Row(
                            children: [
                              const Icon(Icons.work_outline, size: 14, color: AppTheme.sunsetOrange),
                              const SizedBox(width: 4),
                              Text(
                                'Carry-On Bag ${segment.baggage}',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        if (segment.seat != null)
                          Row(
                            children: [
                              const Icon(Icons.luggage, size: 14, color: AppTheme.mediumGray),
                              const SizedBox(width: 4),
                              Text(
                                segment.seat!.contains('Not') ? 'Not included' : 'Checked baggage included',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppTheme.mediumGray,
                                    ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Arrival
              Row(
                children: [
                  Text(
                    segment.arrivalTimeModel,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                segment.arrivalAirportLocation,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.mediumGray,
                    ),
              ),
              Text(
                '${_formatDate(segment.arrivalDateModel)}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.mediumGray,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLayoverIndicator(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.lightGray,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.schedule, size: 16, color: AppTheme.mediumGray),
          const SizedBox(width: 4),
          Text(
            'Layover',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppTheme.mediumGray,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedOptionCard(
    BuildContext context,
    PricedItinerary itinerary,
    AirItineraryPricingInfo pricing,
  ) {
    final totalPrice = pricing.itinTotalFare.totalFare.amount;
    final currency = pricing.itinTotalFare.totalFare.currencyCode;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Selected flight option',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),

          const SizedBox(height: 16),

          // Price and class
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    currency,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.mediumGray,
                        ),
                  ),
                  Text(
                    totalPrice,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppTheme.lightGray,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  itinerary.cabinClass.isNotEmpty ? itinerary.cabinClass : 'Economy Class',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
            ],
          ),

          const Divider(height: 32),

          // Cabin Baggage
          Text(
            'Cabin Baggage',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.work_outline, size: 20, color: AppTheme.sunsetOrange),
              const SizedBox(width: 8),
              Text(
                'Carry-On Bag 7KG',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Check-In Baggage
          Text(
            'Check-In Baggage',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                itinerary.baggageAllowance ? Icons.luggage : Icons.luggage_outlined,
                size: 20,
                color: itinerary.baggageAllowance ? AppTheme.sunsetOrange : AppTheme.mediumGray,
              ),
              const SizedBox(width: 8),
              Text(
                itinerary.baggageAllowance ? 'Checked baggage included' : 'Not included',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: itinerary.baggageAllowance ? AppTheme.nearBlack : AppTheme.mediumGray,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButtons(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Total price display
            if (flightDetails.pricedItineraries.isNotEmpty) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppTheme.mediumGray,
                        ),
                  ),
                  Text(
                    '${flightDetails.pricedItineraries.first.airItineraryPricingInfos.first.itinTotalFare.totalFare.amount} ${flightDetails.pricedItineraries.first.airItineraryPricingInfos.first.itinTotalFare.totalFare.currencyCode}',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.sunsetOrange,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],

            Row(
              children: [
                // Change button
                Expanded(
                  flex: 2,
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.sunsetOrange,
                      side: const BorderSide(color: AppTheme.sunsetOrange, width: 2),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'CHANGE',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: AppTheme.sunsetOrange,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // Book button
                Expanded(
                  flex: 3,
                  child: ElevatedButton(
                    onPressed: () => _handleBooking(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.sunsetOrange,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'BOOK A TICKET',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _handleBooking(BuildContext context) async {
    // Show loading
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(),
      ),
    );

    // Reprice before booking
    final provider = Provider.of<FlightSearchProvider>(context, listen: false);
    final repriceResult = await provider.repriceSelectedFlight();

    // Close loading
    if (context.mounted) {
      Navigator.pop(context);
    }

    if (repriceResult == null) {
      // Reprice failed
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to verify pricing. Please try again.'),
            backgroundColor: AppTheme.error,
          ),
        );
      }
      return;
    }

    // Navigate to passenger info screen
    if (context.mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const PassengerInfoScreen(),
        ),
      );
    }
  }

  String _formatDate(String dateStr) {
    if (dateStr.isEmpty) return '';
    
    // Try to parse the date string
    // The format seems to be like "UDUIUMU.U U8U UJUUUIUNU U2U0U2U5U"
    // which is encoded. For now, return a placeholder
    // You may need to decode this based on your API's encoding
    
    return dateStr.length > 10 ? dateStr.substring(0, 10) : dateStr;
  }
}
