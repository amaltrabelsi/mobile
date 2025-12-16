import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/flight_search_provider.dart';
import '../../config/app_theme.dart';
import '../../utils/airline_logos.dart';
import '../airline_logo_widget.dart';

class FilterModal extends StatefulWidget {
  final String filterType;

  const FilterModal({super.key, required this.filterType});

  @override
  State<FilterModal> createState() => _FilterModalState();
}

class _FilterModalState extends State<FilterModal> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      height: MediaQuery.of(context).size.height * 0.6,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Filter by ${widget.filterType}',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.deepNavy,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const Divider(),
          Expanded(
            child: Consumer<FlightSearchProvider>(
              builder: (context, provider, child) {
                switch (widget.filterType) {
                  case 'Stops':
                    return _buildStopsFilter(provider);
                  case 'Price':
                    return _buildPriceFilter(provider);
                  case 'Airlines':
                    return _buildAirlinesFilter(provider);
                  default:
                    return const Center(child: Text('Filter not implemented'));
                }
              },
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryBlue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Apply Filters', style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStopsFilter(FlightSearchProvider provider) {
    final currentFilters = provider.filterStops ?? [];
    return ListView(
      children: [
        _buildCheckboxTile(
          'Direct', 
          currentFilters.contains(0), 
          (val) {
            final newFilters = List<int>.from(currentFilters);
            if (val == true) newFilters.add(0); else newFilters.remove(0);
            provider.setFilterStops(newFilters.isEmpty ? null : newFilters);
          }
        ),
        _buildCheckboxTile(
          '1 Stop', 
          currentFilters.contains(1), 
          (val) {
            final newFilters = List<int>.from(currentFilters);
            if (val == true) newFilters.add(1); else newFilters.remove(1);
            provider.setFilterStops(newFilters.isEmpty ? null : newFilters);
          }
        ),
        _buildCheckboxTile(
          '2+ Stops', 
          currentFilters.contains(2), 
          (val) {
            final newFilters = List<int>.from(currentFilters);
            if (val == true) newFilters.add(2); else newFilters.remove(2);
            provider.setFilterStops(newFilters.isEmpty ? null : newFilters);
          }
        ),
      ],
    );
  }

  Widget _buildCheckboxTile(String title, bool value, Function(bool?) onChanged) {
    return CheckboxListTile(
      title: Text(title),
      value: value,
      onChanged: onChanged,
      activeColor: AppTheme.primaryBlue,
      contentPadding: EdgeInsets.zero,
    );
  }

  Widget _buildPriceFilter(FlightSearchProvider provider) {
    final min = provider.minPriceInResults;
    final max = provider.maxPriceInResults;
    
    if (min >= max) return const Center(child: Text('Only one price available'));

    final currentMin = provider.filterMinPrice ?? min;
    final currentMax = provider.filterMaxPrice ?? max;

    // Ensure current values are within bounds (handle potential data changes)
    final safeMin = currentMin < min ? min : (currentMin > max ? max : currentMin);
    final safeMax = currentMax > max ? max : (currentMax < min ? min : currentMax);
    
    // Ensure safeMin <= safeMax
    final validMin = safeMin > safeMax ? safeMax : safeMin;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '${validMin.toStringAsFixed(0)} - ${safeMax.toStringAsFixed(0)}',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppTheme.primaryBlue,
          ),
        ),
        const SizedBox(height: 24),
        RangeSlider(
          min: min,
          max: max,
          values: RangeValues(validMin, safeMax),
          divisions: 100,
          activeColor: AppTheme.primaryBlue,
          inactiveColor: AppTheme.lightGray,
          labels: RangeLabels(
            validMin.toStringAsFixed(0),
            safeMax.toStringAsFixed(0),
          ),
          onChanged: (values) {
            provider.setFilterPriceRange(values.start, values.end);
          },
        ),
      ],
    );
  }

  Widget _buildAirlinesFilter(FlightSearchProvider provider) {
    final airlines = provider.availableAirlines;
    final currentFilters = provider.filterAirlines ?? [];
    
    if (airlines.isEmpty) return const Center(child: Text('No airlines found'));

    return ListView.builder(
      itemCount: airlines.length,
      itemBuilder: (context, index) {
        final airline = airlines[index];
        return CheckboxListTile(
          title: Row(
            children: [
              AirlineLogoWidget(
                airline: airline,
                size: 24,
                showCode: false,
                showName: false,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  AirlineLogos.getAirlineName(airline),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          value: currentFilters.contains(airline) || currentFilters.isEmpty && provider.filterAirlines == null,
          onChanged: (val) {
            final newFilters = List<String>.from(currentFilters);
            if (val == true) newFilters.add(airline); else newFilters.remove(airline);
            provider.setFilterAirlines(newFilters.isEmpty ? null : newFilters);
          },
          activeColor: AppTheme.primaryBlue,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        );
      },
    );
  }
}

