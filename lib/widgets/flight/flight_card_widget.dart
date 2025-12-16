import 'package:flutter/material.dart';
import '../../models/flight/flight.dart';
import '../../models/flight/flight_segment.dart';
import '../../config/app_theme.dart';
import '../airline_logo_widget.dart';
import 'package:provider/provider.dart';
import '../../providers/balance_provider.dart';
import '../../utils/airline_logos.dart';

class FlightCardWidget extends StatelessWidget {
  final Flight flight;
  final VoidCallback onTap;
  
  const FlightCardWidget({
    super.key,
    required this.flight,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Extraire le numéro de vol du premier segment
    String flightNumber = '';
    if (flight.originDestinationOptions.isNotEmpty) {
      flightNumber = flight.originDestinationOptions.first.flightNumber;
    }


    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // En-tête : Compagnie + Prix
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Logo et informations de la compagnie
                Expanded(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AirlineLogoWidget(
                        airline: flight.airline,
                        size: 50,
                        showCode: true,
                        showName: false,
                        useNetworkImage: true,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AirlineLogos.getAirlineName(flight.airline),
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            if (flightNumber.isNotEmpty) ...[
                              const SizedBox(height: 2),
                              Text(
                                'Flight $flightNumber',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey.shade600,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(width: 8),

                // Prix
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Consumer<BalanceProvider>(
                        builder: (context, balanceProvider, child) {
                          return Text(
                            balanceProvider.convertPriceString(flight.price.formatted),
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primaryBlue,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          );
                        },
                      ),
                      Text(
                        'Total',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            
            const SizedBox(height: 16),
            const Divider(height: 1),
            const SizedBox(height: 16),
            
            // Détails du trajet - Support multiple segments for round-trip/multi-city
            if (flight.originDestinationOptions.isNotEmpty)
              ...flight.originDestinationOptions.asMap().entries.map((entry) {
                final index = entry.key;
                final segment = entry.value;
                final isLastSegment = index == flight.originDestinationOptions.length - 1;
                
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  // Label for round-trip/multi-city
                    if (flight.originDestinationOptions.length > 1) ...[
                      Text(
                        index == 0 ? 'Outbound' : (index == 1 && flight.originDestinationOptions.length == 2) ? 'Return' : 'Flight ${index + 1}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.primaryBlue,
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                    _buildFlightRoute(segment),
                    if (!isLastSegment) ...[
                      const SizedBox(height: 12),
                      const Divider(height: 1, color: Color(0xFFEEEEEE)),
                      const SizedBox(height: 12),
                    ],
                  ],
                );
              }).toList(),
            
            const SizedBox(height: 16),
            
            // Informations supplémentaires
            _buildAdditionalInfo(),
            
            const SizedBox(height: 16),
            
            // Select button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: flight.canBook ? onTap : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryBlue,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.grey.shade300,
                  disabledForegroundColor: Colors.grey.shade600,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  flight.canBook ? 'SELECT THIS FLIGHT' : 'UNAVAILABLE',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildFlightRoute(FlightSegment segment) {
    return IntrinsicHeight(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Départ
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  segment.departureAirportLocationCode,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  segment.departureTime,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  _formatDate(segment.departureDate),
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          
          // Durée et escales
          Expanded(
            flex: 4, 
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                children: [
                  const Icon(
                    Icons.flight_takeoff,
                    size: 20,
                    color: AppTheme.primaryBlue,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    segment.totalTime,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    width: double.infinity,
                    height: 1,
                    color: Colors.grey.shade300,
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: segment.nbStop == '0' 
                        ? Colors.green.shade50 
                        : Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      segment.nbStop == '0' ? 'Direct' : '${segment.nbStop} stop(s)',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: segment.nbStop == '0' 
                          ? Colors.green.shade700 
                          : Colors.orange.shade700,
                      ),
                      maxLines: 1, 
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Arrivée
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  segment.arrivalAirportLocationCode,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  segment.arrivalTime,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  _formatDate(segment.arrivalDate),
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildAdditionalInfo() {
    return Row(
      children: [
        // Classe
        Flexible(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppTheme.primaryBlue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              flight.originDestinationOptions.isNotEmpty
                  ? flight.originDestinationOptions.first.cabin
                  : 'Economy',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppTheme.primaryBlue,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        
        const SizedBox(width: 8),
        
        // Bagage - Show actual baggage allowance
        if (flight.originDestinationOptions.isNotEmpty && 
            flight.originDestinationOptions.first.baggage.isNotEmpty) ...[
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.luggage,
                    size: 12,
                    color: Colors.green,
                  ),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      flight.originDestinationOptions.first.baggage,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.green.shade700,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
        
        // Statut remboursement
        Flexible(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: flight.isRefundable ? Colors.green.shade50 : Colors.red.shade50,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  flight.isRefundable ? Icons.check_circle : Icons.block,
                  size: 12,
                  color: flight.isRefundable ? Colors.green : Colors.red,
                ),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    flight.isRefundable ? 'Refundable' : 'Non-refundable',
                    style: TextStyle(
                      fontSize: 12,
                      color: flight.isRefundable ? Colors.green.shade700 : Colors.red.shade700,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
  
  String _formatDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      final monthNames = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];
      return '${date.day} ${monthNames[date.month - 1]}';
    } catch (e) {
      return dateStr;
    }
  }
}
