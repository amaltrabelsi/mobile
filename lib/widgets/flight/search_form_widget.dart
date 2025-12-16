import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/flight_search_provider.dart';
import '../../config/app_theme.dart';
import '../../utils/constants.dart';
import '../../models/flight/airport_model.dart';
import '../../screens/search/airport_autocomplete_screen.dart';

class SearchFormWidget extends StatefulWidget {
  final int tripType;
  final VoidCallback onSearch;

  const SearchFormWidget({
    super.key,
    required this.tripType,
    required this.onSearch,
  });

  @override
  State<SearchFormWidget> createState() => _SearchFormWidgetState();
}

class _SearchFormWidgetState extends State<SearchFormWidget> with SingleTickerProviderStateMixin {
  // Local state for multi-city legs to manage UI before syncing with provider
  List<Map<String, dynamic>> _multiCityLegs = [
    {'origin': '', 'destination': '', 'date': DateTime.now().add(const Duration(days: 1))},
    {'origin': '', 'destination': '', 'date': DateTime.now().add(const Duration(days: 5))},
  ];

  late AnimationController _buttonController;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;
  
  late TextEditingController _originController;
  late TextEditingController _destController;

  @override
  void initState() {
    super.initState();
    
    _buttonController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.5).animate(
      CurvedAnimation(parent: _buttonController, curve: const Interval(0.0, 0.5, curve: Curves.easeOut)),
    );

    _slideAnimation = Tween<Offset>(begin: Offset.zero, end: const Offset(1.5, -1.5)).animate(
      CurvedAnimation(parent: _buttonController, curve: const Interval(0.2, 1.0, curve: Curves.easeInOut)),
    );
    
    _originController = TextEditingController();
    _destController = TextEditingController();

    // Initialize provider with default legs if needed
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<FlightSearchProvider>(context, listen: false);
      
      _originController.text = provider.origin ?? '';
      _destController.text = provider.destination ?? '';
      
      if (widget.tripType == AppConstants.multiCity) {
        if (provider.multiCityLegs == null || provider.multiCityLegs!.isEmpty) {
          provider.setMultiCityLegs(_multiCityLegs);
        } else {
          setState(() {
            _multiCityLegs = List.from(provider.multiCityLegs!);
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _buttonController.dispose();
    _originController.dispose();
    _destController.dispose();
    super.dispose();
  }

  Future<void> _handleSearchTap() async {
    await _buttonController.forward();
    widget.onSearch();
    _buttonController.reset();
  }

  Future<void> _selectDate(BuildContext context, bool isReturn) async {
    final provider = Provider.of<FlightSearchProvider>(context, listen: false);
    
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppTheme.primaryBlue,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: AppTheme.nearBlack,
            ),
          ),
          child: child!,
        );
      },
    );
    
    if (picked != null) {
      if (isReturn) {
        provider.setReturnDate(picked);
      } else {
        provider.setDepartureDate(picked);
      }
    }
  }

  Future<void> _selectMultiCityDate(BuildContext context, int index) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _multiCityLegs[index]['date'] as DateTime,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppTheme.primaryBlue,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: AppTheme.nearBlack,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _multiCityLegs[index]['date'] = picked;
      });
      _updateProvider();
    }
  }

  void _updateProvider() {
    Provider.of<FlightSearchProvider>(context, listen: false)
        .setMultiCityLegs(_multiCityLegs);
  }

  void _addLeg() {
    if (_multiCityLegs.length < 5) {
      setState(() {
        _multiCityLegs.add({
          'origin': '',
          'destination': '',
          'date': _multiCityLegs.last['date'].add(const Duration(days: 2)),
        });
      });
      _updateProvider();
    }
  }

  void _removeLeg(int index) {
    if (_multiCityLegs.length > 2) {
      setState(() {
        _multiCityLegs.removeAt(index);
      });
      _updateProvider();
    }
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'Select Date';
    return '${date.day}/${date.month}/${date.year}';
  }

  Future<void> _openAirportSearch({required bool isOrigin}) async {
    final airport = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AirportAutocompleteScreen()),
    );

    if (airport != null && airport is Airport) {
      setState(() {
        if (isOrigin) {
          _originController.text = airport.code;
          Provider.of<FlightSearchProvider>(context, listen: false).setOrigin(airport.code);
        } else {
          _destController.text = airport.code;
          Provider.of<FlightSearchProvider>(context, listen: false).setDestination(airport.code);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FlightSearchProvider>(
      builder: (context, provider, child) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.tripType == AppConstants.multiCity)
                _buildMultiCityForm()
              else
                _buildStandardForm(provider),

              const SizedBox(height: 24),
              
              // Passengers
              Text(
                'Passengers',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 16),
              _PassengerCounter(
                label: 'Adults',
                count: provider.adults,
                onIncrement: () => provider.setAdults(provider.adults + 1),
                onDecrement: () {
                  if (provider.adults > 1) {
                    provider.setAdults(provider.adults - 1);
                  }
                },
              ),
              const SizedBox(height: 12),
              _PassengerCounter(
                label: 'Children (2-11 years)',
                count: provider.children,
                onIncrement: () => provider.setChildren(provider.children + 1),
                onDecrement: () {
                  if (provider.children > 0) {
                    provider.setChildren(provider.children - 1);
                  }
                },
              ),
              const SizedBox(height: 12),
              _PassengerCounter(
                label: 'Infants (under 2 years)',
                count: provider.infants,
                onIncrement: () => provider.setInfants(provider.infants + 1),
                onDecrement: () {
                  if (provider.infants > 0) {
                    provider.setInfants(provider.infants - 1);
                  }
                },
              ),
              const SizedBox(height: 24),
              
              // Calendar Search (±3 days) - Only for standard search
              if (widget.tripType != AppConstants.multiCity)
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Flexible dates (±3 days)'),
                  subtitle: const Text('Find flights 3 days before/after'),
                  value: provider.calendarSearch,
                  onChanged: (value) => provider.setCalendarSearch(value),
                  activeThumbColor: AppTheme.primaryBlue,
                ),
              const SizedBox(height: 32),
              
              // Search Button
              Container(
                width: double.infinity,
                height: 56,
                decoration: BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryBlue.withValues(alpha: 0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: provider.isSearching ? null : _handleSearchTap,
                    borderRadius: BorderRadius.circular(16),
                    child: Center(
                      child: provider.isSearching
                          ? const SizedBox(
                              height: 24,
                              width: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  'Search Flights',
                                  style: TextStyle(
                                    fontSize: 18, 
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                AnimatedBuilder(
                                  animation: _buttonController,
                                  builder: (context, child) {
                                    return Transform.translate(
                                      offset: _slideAnimation.value * 20, // Slide distance
                                      child: Transform.scale(
                                        scale: _scaleAnimation.value,
                                        child: Transform.rotate(
                                          angle: _buttonController.value * -0.5, // Tilt up
                                          child: const Icon(Icons.flight_takeoff, color: Colors.white),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ],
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

  Widget _buildStandardForm(FlightSearchProvider provider) {
    return Column(
      children: [
        // Route Selection Card
        Card(
          elevation: 4,
          shadowColor: Colors.black.withValues(alpha: 0.1),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Column(
                children: [
                  // Origin
                  _buildLocationField(
                    controller: _originController,
                    label: 'From',
                    icon: Icons.flight_takeoff,
                    hint: 'Select Origin',
                    onTap: () => _openAirportSearch(isOrigin: true),
                    isValid: provider.origin?.isNotEmpty == true,
                  ),
                  const Divider(height: 1, thickness: 1, indent: 16, endIndent: 16),
                  // Destination
                  _buildLocationField(
                    controller: _destController,
                    label: 'To',
                    icon: Icons.flight_land,
                    hint: 'Select Destination',
                    onTap: () => _openAirportSearch(isOrigin: false),
                    isValid: provider.destination?.isNotEmpty == true,
                  ),
                ],
              ),
              // Swap Button
              Positioned(
                right: 24,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                    border: Border.all(color: AppTheme.lightGray),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.swap_vert, color: AppTheme.sunsetOrange),
                    onPressed: () {
                      final temp = provider.origin;
                      provider.setOrigin(provider.destination);
                      provider.setDestination(temp);
                      
                      _originController.text = provider.origin ?? '';
                      _destController.text = provider.destination ?? '';
                    },
                    tooltip: 'Swap Origin & Destination',
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        
        // Dates Row
        Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: () => _selectDate(context, false),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.mediumGray),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Departure', style: TextStyle(color: AppTheme.mediumGray, fontSize: 12)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.calendar_today, size: 16, color: AppTheme.primaryBlue),
                          const SizedBox(width: 8),
                          Text(
                            _formatDate(provider.departureDate),
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (widget.tripType == AppConstants.roundTrip) ...[
              const SizedBox(width: 12),
              Expanded(
                child: InkWell(
                  onTap: () => _selectDate(context, true),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppTheme.mediumGray),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Return', style: TextStyle(color: AppTheme.mediumGray, fontSize: 12)),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.calendar_today, size: 16, color: AppTheme.primaryBlue),
                            const SizedBox(width: 8),
                            Text(
                              _formatDate(provider.returnDate),
                              style: const TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 16),
        
        // Cabin Class
        DropdownButtonFormField<String>(
          initialValue: provider.cabinClass,
          decoration: const InputDecoration(
            labelText: 'Cabin Class',
            prefixIcon: Icon(Icons.airline_seat_recline_normal, color: AppTheme.primaryBlue),
            border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
          ),
          items: const [
            DropdownMenuItem(
              value: AppConstants.economyClass,
              child: Text('Economy'),
            ),
            DropdownMenuItem(
              value: AppConstants.businessClass,
              child: Text('Business'),
            ),
            DropdownMenuItem(
              value: AppConstants.firstClass,
              child: Text('First Class'),
            ),
            DropdownMenuItem(
              value: AppConstants.premiumClass,
              child: Text('Premium Economy'),
            ),
          ],
          onChanged: (value) {
            if (value != null) {
              provider.setCabinClass(value);
            }
          },
        ),
      ],
    );
  }

  Widget _buildLocationField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String hint,
    required VoidCallback onTap,
    required bool isValid,
  }) {
    return InkWell(
      onTap: onTap,
      child: IgnorePointer(
        child: TextFormField(
          controller: controller,
          decoration: InputDecoration(
            labelText: label,
            prefixIcon: Icon(icon, color: AppTheme.primaryBlue),
            hintText: hint,
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            contentPadding: const EdgeInsets.all(16),
            suffixIcon: isValid 
                ? const Icon(Icons.check_circle, color: AppTheme.success, size: 20)
                : null,
          ),
          readOnly: true, // Prevent keyboard
        ),
      ),
    );
  }

  Widget _buildMultiCityForm() {
    return Column(
      children: [
        ..._multiCityLegs.asMap().entries.map((entry) {
          final index = entry.key;
          final leg = entry.value;
          
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Flight ${index + 1}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryBlue,
                        ),
                      ),
                      if (_multiCityLegs.length > 2)
                        IconButton(
                          icon: const Icon(Icons.delete_outline, color: AppTheme.error),
                          onPressed: () => _removeLeg(index),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () async {
                            final airport = await Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const AirportAutocompleteScreen()),
                            );
                            if (airport != null && airport is Airport) {
                              setState(() {
                                _multiCityLegs[index]['origin'] = airport.code;
                              });
                              _updateProvider();
                            }
                          },
                          child: InputDecorator(
                             decoration: const InputDecoration(
                               labelText: 'From',
                               isDense: true,
                               border: OutlineInputBorder(),
                             ),
                             child: Text(
                               (leg['origin'] as String).isEmpty ? 'Select' : leg['origin'],
                             ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: InkWell(
                          onTap: () async {
                            final airport = await Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const AirportAutocompleteScreen()),
                            );
                            if (airport != null && airport is Airport) {
                              setState(() {
                                _multiCityLegs[index]['destination'] = airport.code;
                              });
                              _updateProvider();
                            }
                          },
                          child: InputDecorator(
                             decoration: const InputDecoration(
                               labelText: 'To',
                               isDense: true,
                               border: OutlineInputBorder(),
                             ),
                             child: Text(
                               (leg['destination'] as String).isEmpty ? 'Select' : leg['destination'],
                             ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  InkWell(
                    onTap: () => _selectMultiCityDate(context, index),
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        labelText: 'Date',
                        prefixIcon: Icon(Icons.calendar_today, size: 20),
                        isDense: true,
                        border: OutlineInputBorder(),
                      ),
                      child: Text(
                        _formatDate(leg['date'] as DateTime?),
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
        
        if (_multiCityLegs.length < 5)
          OutlinedButton.icon(
            onPressed: _addLeg,
            icon: const Icon(Icons.add),
            label: const Text('Add Flight'),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(double.infinity, 48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
      ],
    );
  }
}

class _PassengerCounter extends StatelessWidget {
  final String label;
  final int count;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const _PassengerCounter({
    required this.label,
    required this.count,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodyLarge),
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.remove_circle_outline),
              onPressed: onDecrement,
              color: AppTheme.primaryBlue,
            ),
            SizedBox(
              width: 40,
              child: Center(
                child: Text(
                  count.toString(),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.add_circle_outline),
              onPressed: onIncrement,
              color: AppTheme.primaryBlue,
            ),
          ],
        ),
      ],
    );
  }
}

