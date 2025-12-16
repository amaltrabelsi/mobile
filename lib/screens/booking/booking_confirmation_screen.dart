import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/flight_search_provider.dart';
import '../../providers/booking_provider.dart';
import '../../config/app_theme.dart';

class BookingConfirmationScreen extends StatelessWidget {
  const BookingConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final searchProvider = Provider.of<FlightSearchProvider>(context);
    final bookingProvider = Provider.of<BookingProvider>(context);
    final flight = searchProvider.selectedFlight;

    if (flight == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Booking')),
        body: const Center(child: Text('No flight selected')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Confirm Booking'),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Flight Summary
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Flight Summary',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              Text(
                                flight.price.formatted,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                      color: AppTheme.primaryBlue,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            ],
                          ),
                          const Divider(height: 24),
                          ...flight.originDestinationOptions.map((segment) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${segment.departureAirportLocationCode} → ${segment.arrivalAirportLocationCode}',
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium,
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          '${segment.departureDate} • ${segment.totalTime}',
                                          style:
                                              Theme.of(context).textTheme.bodySmall,
                                        ),
                                        Text(
                                          '${segment.airlineCode} ${segment.flightNumber}',
                                          style:
                                              Theme.of(context).textTheme.bodySmall,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Passengers Summary
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Passengers (${bookingProvider.passengers.length})',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const Divider(height: 24),
                          ...bookingProvider.passengers.asMap().entries.map(
                            (entry) {
                              final index = entry.key;
                              final passenger = entry.value;
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: AppTheme.primaryBlue.withValues(alpha: 0.1),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Center(
                                        child: Text(
                                          '${index + 1}',
                                          style: const TextStyle(
                                            color: AppTheme.primaryBlue,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            passenger.fullName,
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium,
                                          ),
                                          Text(
                                            'Passport: ${passenger.passportNumber}',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Contact Information
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Contact Information',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const Divider(height: 24),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.email),
                            title: Text(bookingProvider.contactEmail ?? ''),
                          ),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.phone),
                            title: Text(bookingProvider.contactPhone ?? ''),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Important Notice
                  Card(
                    color: AppTheme.warning.withValues(alpha: 0.1),
                    child: const Padding(
                      padding: EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Icon(Icons.info_outline, color: AppTheme.warning),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Please review all information carefully before confirming your booking.',
                              style: TextStyle(color: AppTheme.warning),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Confirm Button
          Consumer<BookingProvider>(
            builder: (context, bookingProvider, child) {
              final searchProvider = Provider.of<FlightSearchProvider>(context);
              final isLoading = bookingProvider.isBooking || searchProvider.isRepricing;
              
              return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 10,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: isLoading
                        ? null
                        : () => _confirmBooking(context),
                    child: isLoading
                        ? const SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor:
                                  AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : const Text('Confirm & Book'),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Future<void> _confirmBooking(BuildContext context) async {
    final searchProvider =
        Provider.of<FlightSearchProvider>(context, listen: false);
    final bookingProvider =
        Provider.of<BookingProvider>(context, listen: false);

    // Use validFareSourceCode to ensure we have the latest token from reprice/availability
    final fareSourceCode = searchProvider.validFareSourceCode;
    if (fareSourceCode.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Invalid session. Please search again.')),
        );
        return;
    }

    // 1. Reprice Ticket
    final currentPrice = searchProvider.selectedFlight?.price.value ?? 0.0;
    final currency = searchProvider.selectedFlight?.price.currencyCode ?? '';
    
    final double? newPrice = await searchProvider.repriceSelectedFlight();
    
    if (!context.mounted) return;

    if (newPrice == null) {
       ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to verify latest price. Please try again.'),
          backgroundColor: AppTheme.error,
        ),
      );
      return;
    }

    // 2. Check for price change
    if ((newPrice - currentPrice).abs() > 0.1) {
       final confirmed = await showDialog<bool>(
         context: context,
         builder: (ctx) => AlertDialog(
           title: const Text('Price Update'),
           content: Text('The price has changed from $currency $currentPrice to $currency $newPrice. Do you want to proceed?'),
           actions: [
             TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
             TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Proceed')),
           ],
         ),
       );
       
       if (confirmed != true) return;
    }

    final success = await bookingProvider.createBooking(fareSourceCode);

    if (!context.mounted) return;

    if (success) {
      // Show success dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: AppTheme.success,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 32,
                ),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Text('Booking Confirmed!'),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (bookingProvider.bookingResult?.pnr != null) ...[
                const Text('Your booking has been confirmed.'),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.lightGray,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'PNR:',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.darkGray,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        bookingProvider.bookingResult!.pnr!,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                        ),
                      ),

                    ],
                  ),
                ),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
              },
              child: const Text('Close'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                _orderTicket(context);
              },
              child: const Text('Order Ticket Now'),
            ),
          ],
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            bookingProvider.bookingError ?? 'Booking failed',
          ),
          backgroundColor: AppTheme.error,
        ),
      );
    }
  }

  Future<void> _orderTicket(BuildContext context) async {
    final bookingProvider = Provider.of<BookingProvider>(context, listen: false);
    final bookingResult = bookingProvider.bookingResult;
    
    if (bookingResult?.ref == null) return;

    // Show loading
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => const Center(
        child: CircularProgressIndicator(),
      ),
    );

    final success = await bookingProvider.ticketBooking(bookingResult!.ref!, 'CASH');
    
    // Hide loading
    if (context.mounted) {
      Navigator.pop(context);
    }

    if (!context.mounted) return;

    if (success) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Tichet Ordered Successfully'),
          content: const Text('Your ticket has been ordered. You can view it in My Bookings.'),
          actions: [
             TextButton(
              onPressed: () {
                Navigator.of(ctx).pop(); // Close dialog
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              child: const Text('Go Home'),
            ),
          ],
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(bookingProvider.error ?? 'Failed to order ticket'),
          backgroundColor: AppTheme.error,
        ),
      );
    }
  }
}

