import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/flight/flight.dart';
import '../../models/flight/flight_detail.dart';
import '../../providers/flight_search_provider.dart';
import '../booking/passenger_info_screen.dart';
import '../../config/app_theme.dart';
import '../../widgets/airline_logo_widget.dart';
import '../../providers/balance_provider.dart';
import '../../utils/airline_logos.dart';

class FlightDetailScreen extends StatefulWidget {
  const FlightDetailScreen({super.key});

  @override
  State<FlightDetailScreen> createState() => _FlightDetailScreenState();
}

class _FlightDetailScreenState extends State<FlightDetailScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<FlightSearchProvider>(context, listen: false);
      if (provider.selectedFlight != null) {
        // Only load flight detail if not already synchronized from class selection
        if (provider.flightDetail == null) {
          provider.loadFlightDetail(provider.selectedFlight!.fareSourceCode);
        }
        provider.loadFareRules();
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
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
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Icon(
                        Icons.arrow_drop_down,
                        color: Colors.black,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
        title: const Text(
          'Flight details',
          style: TextStyle(
            color: Colors.black, 
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppTheme.primaryBlue,
          unselectedLabelColor: Colors.grey,
          indicatorColor: AppTheme.primaryBlue,
          tabs: const [
            Tab(text: 'Itinerary'),
            Tab(text: 'Fare Rules'),
          ],
        ),
      ),
      body: Consumer<FlightSearchProvider>(
        builder: (context, provider, child) {
          final flight = provider.selectedFlight;
          final flightDetail = provider.flightDetail;

          if (flight == null) {
            return const Center(child: Text('No flight selected'));
          }

          if (provider.flightDetail == null) {
             return const Center(child: CircularProgressIndicator(color: AppTheme.primaryBlue));
          }

          return Column(
            children: [
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildHeaderSummary(flight, flightDetail!),
                          const SizedBox(height: 10),
                          const Divider(thickness: 1, color: Color(0xFFEEEEEE)),
                          const SizedBox(height: 20),
                          _buildTimeline(flightDetail),
                        ],
                      ),
                    ),
                    _buildFareRulesTab(provider),
                  ],
                ),
              ),
              _buildBottomBar(context, flight),
            ],
          );
        },
      ),
    );
  }

  Widget _buildFareRulesTab(FlightSearchProvider provider) {
    if (provider.isLoadingFareRules) {
      return const Center(child: CircularProgressIndicator(color: AppTheme.primaryBlue));
    }
    
    final rules = provider.fareRules;
    if (rules == null || !rules.success) {
      return const Center(child: Text('No fare rules available'));
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (rules.baggageInfos.isNotEmpty) ...[
            const Text(
              'Baggage Information',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...rules.baggageInfos.map((baggage) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF8F9FA),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Row(
                children: [
                  const Icon(Icons.luggage, color: AppTheme.primaryBlue),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${baggage.departure} - ${baggage.arrival}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text('Baggage: ${baggage.baggage}'),
                        Text('Flight: ${baggage.airline} ${baggage.flightNo}', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
            )),
            const SizedBox(height: 24),
          ],

          if (rules.fareRules.isNotEmpty) ...[
            const Text(
              'Fare Rules',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...rules.fareRules.map((rule) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryBlue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    '${rule.airline} - ${rule.cityPair}',
                    style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryBlue),
                  ),
                ),
                const SizedBox(height: 8),
                ...rule.ruleDetails.map((detail) => ExpansionTile(
                  title: Text(
                    detail.category,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        detail.rules,
                        style: const TextStyle(fontSize: 13, height: 1.5),
                      ),
                    ),
                  ],
                )),
                const SizedBox(height: 16),
              ],
            )),
          ],
        ],
      ),
    );
  }

  Widget _buildHeaderSummary(Flight flight, FlightDetail detail) {
    if (detail.originDestinationOptions.isEmpty) {
      return const SizedBox.shrink();
    }

    // Calculate total information across ALL originDestinationOptions
    int totalMinutes = 0;
    int totalSegments = 0;
    String? firstDepartureAirport;
    String? lastArrivalAirport;
    String? firstDepartureDate;
    String? firstDepartureTime;
    String? lastArrivalDate;
    String? lastArrivalTime;
    String? classCabin;
    
    for (var option in detail.originDestinationOptions) {
      if (option.segments.isEmpty) continue;
      
      // First departure overall
      if (firstDepartureAirport == null) {
        firstDepartureAirport = option.segments.first.departureAirport;
        firstDepartureDate = option.segments.first.departureDate;
        firstDepartureTime = option.segments.first.departureTime;
      }
      
      // Last arrival overall
      lastArrivalAirport = option.segments.last.arrivalAirport;
      lastArrivalDate = option.segments.last.arrivalDate;
      lastArrivalTime = option.segments.last.arrivalTime;
      
      // Class cabin (from first segment)
      classCabin ??= option.segments.first.classCabin;
      
      // Total duration
      for (var seg in option.segments) {
        totalMinutes += _parseDurationToMinutes(seg.flightDuration);
        if (seg.stopOverTime.isNotEmpty && seg.stopOverTime != 'null') {
          totalMinutes += _parseDurationToMinutes(seg.stopOverTime.replaceAll('H', 'h').replaceAll('M', 'm'));
        }
        totalSegments++;
      }
    }

    String getCity(String? airportString) {
      if (airportString == null) return '';
      final parts = airportString.split(' - ');
      if (parts.length >= 3) return parts.last;
      return parts.first; 
    }

    final originCity = getCity(firstDepartureAirport);
    final destCity = getCity(lastArrivalAirport);
    
    final hours = totalMinutes ~/ 60;
    final minutes = totalMinutes % 60;
    final durationStr = '$hours hour $minutes minute in flight';

    // Trip type label
    String tripTypeLabel;
    if (detail.originDestinationOptions.length == 1) {
      tripTypeLabel = totalSegments > 1 ? 'Stop' : 'Direct';
    } else if (detail.originDestinationOptions.length == 2) {
      tripTypeLabel = 'Round Trip';
    } else {
      tripTypeLabel = 'Multi-City';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Added Airline Logo and Name
        Row(
          children: [
            AirlineLogoWidget(
              airline: flight.airline,
              size: 32,
              showCode: false,
              showName: false,
              useNetworkImage: true,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                AirlineLogos.getAirlineName(flight.airline),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.black87,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        
        Text(
          '$durationStr • $tripTypeLabel • ${classCabin ?? "Economy"} Class',
          style: TextStyle(color: Colors.grey[600], fontSize: 13),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 8),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            '$originCity - $destCity',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          '${firstDepartureTime ?? ""} • ${_formatDate(firstDepartureDate ?? "")} - ${lastArrivalTime ?? ""} • ${_formatDate(lastArrivalDate ?? "")}',
          style: TextStyle(color: Colors.grey[600], fontSize: 14),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  int _parseDurationToMinutes(String duration) {
    try {
      if (duration.contains(':')) {
        final parts = duration.split(':');
        return (int.parse(parts[0]) * 60) + int.parse(parts[1]);
      }
      if (duration.toLowerCase().contains('h')) {
        final parts = duration.toLowerCase().split('h');
        final h = int.parse(parts[0].trim());
        final mPart = parts[1].replaceAll('m', '').trim();
        final m = mPart.isEmpty ? 0 : int.parse(mPart);
        return (h * 60) + m;
      }
      return 0;
    } catch (e) {
      return 0;
    }
  }

  String _formatDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
      return '${date.day} ${months[date.month - 1]} ${date.year}';
    } catch (e) {
      return dateStr;
    }
  }

  Widget _buildTimeline(FlightDetail detail) {
    if (detail.originDestinationOptions.isEmpty) return const SizedBox.shrink();
    
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: detail.originDestinationOptions.length,
      itemBuilder: (context, optionIndex) {
        final option = detail.originDestinationOptions[optionIndex];
        final segments = option.segments;
        final isLastOption = optionIndex == detail.originDestinationOptions.length - 1;
        
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section label for round-trip/multi-city
            if (detail.originDestinationOptions.length > 1) ...[
              Padding(
                padding: EdgeInsets.only(bottom: 16, top: optionIndex == 0 ? 0 : 24),
                child: Text(
                  optionIndex == 0 
                    ? 'Outbound Flight' 
                    : (optionIndex == 1 && detail.originDestinationOptions.length == 2) 
                      ? 'Return Flight' 
                      : 'Flight ${optionIndex + 1}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primaryBlue,
                  ),
                ),
              ),
            ],
            
            // Segments for this option
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: segments.length,
              itemBuilder: (context, segmentIndex) {
                final segment = segments[segmentIndex];
                final isLastSegment = segmentIndex == segments.length - 1;
                
                return Column(
                  children: [
                    _buildSegment(segment, isLastSegment && isLastOption),
                    if (!isLastSegment)
                      _buildLayover(segment),
                  ],
                );
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildSegment(SegmentDetail segment, bool isLastSegment) {
    List<String> parseAirport(String raw) {
      final parts = raw.split(' - ');
      if (parts.length >= 3) {
        return [parts[0], parts[1], parts[2]];
      } else if (parts.length == 2) {
        return [parts[0], parts[1], parts[1]];
      }
      return [raw, raw, raw];
    }

    final depInfo = parseAirport(segment.departureAirport);
    final arrInfo = parseAirport(segment.arrivalAirport);
    
    String formatDuration(String raw) {
       if (raw.contains(':')) {
         final parts = raw.split(':');
         return '${int.parse(parts[0])}h ${parts[1]}m';
       }
       return raw;
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 50,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  segment.departureTime,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 45),
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 12, color: Colors.grey),
                    const SizedBox(width: 2),
                    Flexible(
                      child: Text(
                        formatDuration(segment.flightDuration),
                        style: const TextStyle(fontSize: 11, color: Colors.grey),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  segment.arrivalTime,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
          ),
          
          const SizedBox(width: 8),

          Column(
            children: [
              _buildDot(true),
              Expanded(
                child: Container(
                  width: 2,
                  color: AppTheme.primaryBlue,
                ),
              ),
              _buildDot(false),
            ],
          ),
          
          const SizedBox(width: 16),
          
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildAirportBox(
                  city: depInfo[2],
                  airportName: depInfo[1],
                  date: _formatDate(segment.departureDate),
                ),
                
                const SizedBox(height: 30),
                
                // Flight information section
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryBlue.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.primaryBlue.withOpacity(0.2)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Logo et informations de la compagnie
                      Row(
                        children: [
                          AirlineLogoWidget(
                            airline: segment.airlineCode.isNotEmpty ? segment.airlineCode : segment.airline,
                            size: 48,
                            showCode: true,
                            showName: false,
                            useNetworkImage: true,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  segment.airline,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Flight ${segment.flightNum}',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey.shade700,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 16),
                      
                      // Détails du segment
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Expanded(
                            child: _buildFlightDetailItem(
                              icon: Icons.flight_takeoff,
                              title: 'Departure',
                              value: '${segment.departureTime}\n${_formatDate(segment.departureDate)}',
                            ),
                          ),
                          Expanded(
                            child: _buildFlightDetailItem(
                              icon: Icons.flight_land,
                              title: 'Arrival',
                              value: '${segment.arrivalTime}\n${_formatDate(segment.arrivalDate)}',
                            ),
                          ),
                          Expanded(
                            child: _buildFlightDetailItem(
                              icon: Icons.schedule,
                              title: 'Duration',
                              value: segment.flightDuration.isNotEmpty ? segment.flightDuration : "N/A",
                            ),
                          ),
                          Expanded(
                            child: _buildFlightDetailItem(
                              icon: Icons.airline_seat_recline_normal,
                              title: 'Class',
                              value: segment.classCabin.isNotEmpty ? segment.classCabin : 'Economy',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 30),
                
                _buildAirportBox(
                  city: arrInfo[2],
                  airportName: arrInfo[1],
                  date: _formatDate(segment.arrivalDate),
                ),
                
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLayover(SegmentDetail segment) {
    if (segment.stopOverTime.isEmpty || segment.stopOverTime == 'null') {
      return const SizedBox(height: 24);
    }

    final parts = segment.arrivalAirport.split(' - ');
    final city = parts.length >= 3 ? parts[2] : (parts.isNotEmpty ? parts.last : '');
    final code = parts.isNotEmpty ? parts[0] : '';
    
    String formatLayover(String raw) {
      return raw.replaceAll('H', ' hour').replaceAll('M', ' minute');
    }

    return Row(
      children: [
        const SizedBox(width: 50 + 8 + 16),
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(bottom: 24),
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              color: AppTheme.primaryBlue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'Layover ${formatLayover(segment.stopOverTime)} in $code, $city',
              style: const TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDot(bool isTop) {
    return Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppTheme.primaryBlue, width: 2.5),
        shape: BoxShape.circle,
      ),
    );
  }

  Widget _buildFlightDetailItem({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Column(
      children: [
        Icon(icon, size: 20, color: AppTheme.primaryBlue),
        const SizedBox(height: 4),
        Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildAirportBox({required String city, required String airportName, required String date}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            city,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            airportName,
            style: TextStyle(color: Colors.grey[600], fontSize: 13),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          Text(
            date,
            style: TextStyle(color: Colors.grey[800], fontSize: 13, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context, Flight flight) {
    return Consumer<FlightSearchProvider>(
      builder: (context, provider, child) {
        // Use repriced amount from selectedClassDetails if available
        String displayPrice = flight.price.formatted;
        
        if (provider.selectedClassDetails != null && 
            provider.selectedClassDetails!.pricedItineraries.isNotEmpty) {
          final itinerary = provider.selectedClassDetails!.pricedItineraries.first;
          if (itinerary.airItineraryPricingInfos.isNotEmpty) {
            final pricingInfo = itinerary.airItineraryPricingInfos.first;
            final totalFare = pricingInfo.itinTotalFare.totaleFare;
            final currency = pricingInfo.itinTotalFare.totalFare.currencyCode;
            displayPrice = '$currency ${totalFare.toStringAsFixed(0)}';
          }
        }

        return Container(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 16,
            bottom: MediaQuery.of(context).padding.bottom + 16,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Total',
                    style: TextStyle(color: Colors.grey[500], fontSize: 12),
                  ),
                  const SizedBox(height: 2),
                  Consumer<BalanceProvider>(
                    builder: (context, balanceProvider, child) {
                      return Text(
                        balanceProvider.convertPriceString(displayPrice),
                        style: const TextStyle(
                          color: AppTheme.primaryBlue,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(width: 24),
              Expanded(
                child: SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () async {
                      final provider = Provider.of<FlightSearchProvider>(context, listen: false);
                      
                      // Show loading
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (context) => const Center(
                          child: CircularProgressIndicator(color: Colors.white),
                        ),
                      );

                      // Verify pricing (Step 7: Reprice)
                      // "Faire Logiquement": Must reprice before booking
                      final isRepriced = await provider.repriceSelectedFlight();
                      
                      // Hide loading
                      if (context.mounted) {
                        Navigator.pop(context); // Pop dialog
                      }

                      if (!context.mounted) return;

                      if (isRepriced != null) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const PassengerInfoScreen(),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(provider.repriceError ?? 'Price verification failed. Please try again.'),
                            backgroundColor: AppTheme.error,
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryBlue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'BOOK A TICKET',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}