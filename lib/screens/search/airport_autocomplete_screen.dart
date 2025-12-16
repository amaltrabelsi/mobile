import 'package:flutter/material.dart';
import '../../models/flight/airport_model.dart';
import '../../config/app_theme.dart';

class AirportAutocompleteScreen extends StatefulWidget {
  const AirportAutocompleteScreen({super.key});

  @override
  State<AirportAutocompleteScreen> createState() => _AirportAutocompleteScreenState();
}

class _AirportAutocompleteScreenState extends State<AirportAutocompleteScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Airport> _filteredAirports = [];
  Map<String, List<Airport>> _groupedAirports = {};

  @override
  void initState() {
    super.initState();
    _filterAirports('');
  }

  void _filterAirports(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredAirports = Airport.mockAirports;
      } else {
        final lowerQuery = query.toLowerCase();
        _filteredAirports = Airport.mockAirports.where((airport) {
          return airport.city.toLowerCase().contains(lowerQuery) ||
              airport.code.toLowerCase().contains(lowerQuery) ||
              airport.country.toLowerCase().contains(lowerQuery) ||
              airport.name.toLowerCase().contains(lowerQuery);
        }).toList();
      }

      // Group by country
      _groupedAirports = {};
      for (var airport in _filteredAirports) {
        if (!_groupedAirports.containsKey(airport.country)) {
          _groupedAirports[airport.country] = [];
        }
        _groupedAirports[airport.country]!.add(airport);
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Search Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(bottom: BorderSide(color: Colors.black12)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      autofocus: true,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                      decoration: const InputDecoration(
                        hintText: 'Search city or airport',
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                      ),
                      onChanged: _filterAirports,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),

            // Results List
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: _groupedAirports.length,
                itemBuilder: (context, index) {
                  final country = _groupedAirports.keys.elementAt(index);
                  final airports = _groupedAirports[country]!;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Country Header
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
                        child: Row(
                          children: [
                            const Icon(Icons.map_outlined, size: 18, color: AppTheme.primaryBlue),
                            const SizedBox(width: 8),
                            Text(
                              country,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.primaryBlue,
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      // Airports
                      ...airports.map((airport) => _buildAirportTile(airport)).toList(),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAirportTile(Airport airport) {
    return InkWell(
      onTap: () {
        Navigator.pop(context, airport);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            // Airport Icon/Avatar
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.local_airport, color: Colors.grey),
            ),
            const SizedBox(width: 16),
            
            // Airport Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    airport.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${airport.city}, ${airport.country}',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            
            // Airport Code badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                border: Border.all(color: AppTheme.primaryBlue),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                airport.code,
                style: const TextStyle(
                  color: AppTheme.primaryBlue,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
