import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/flight_search_provider.dart';
import '../../config/app_theme.dart';
import '../../utils/constants.dart';
import '../../widgets/flight/search_form_widget.dart';
import 'flight_results_screen.dart';
import '../../widgets/loading/loading_screen.dart';
import '../../widgets/loading/sky_explorer_loading_screen.dart';

class FlightSearchScreen extends StatefulWidget {
  const FlightSearchScreen({super.key});

  @override
  State<FlightSearchScreen> createState() => _FlightSearchScreenState();
}

class _FlightSearchScreenState extends State<FlightSearchScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      final provider =
          Provider.of<FlightSearchProvider>(context, listen: false);
      if (_tabController.index == 0) {
        provider.setTripType(AppConstants.oneWay);
      } else if (_tabController.index == 1) {
        provider.setTripType(AppConstants.roundTrip);
      } else {
        provider.setTripType(AppConstants.multiCity);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _handleSearch() async {
    final provider = Provider.of<FlightSearchProvider>(context, listen: false);
    
    // Show premium loading screen
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => 
            const SkyExplorerLoadingScreen(message: 'Préparation de votre voyage...'),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );

    await provider.searchFlights();
    
    if (!mounted) return;
    
    // Remove loading screen
    Navigator.pop(context);

    if (provider.searchResults.isNotEmpty) {
      // Navigate to results screen
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const FlightResultsScreen(),
        ),
      );
    } else if (provider.searchError != null) {
      // Show error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(provider.searchError!),
          backgroundColor: AppTheme.error,
        ),
      );
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Flights'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Container(
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            decoration: BoxDecoration(
              color: AppTheme.deepNavy.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(25),
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                color: AppTheme.sunsetOrange,
                borderRadius: BorderRadius.circular(25),
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white70,
              dividerColor: Colors.transparent,
              labelStyle: const TextStyle(fontWeight: FontWeight.bold),
              tabs: const [
                Tab(text: 'One Way'),
                Tab(text: 'Round Trip'),
                Tab(text: 'Multi-City'),
              ],
            ),
          ),
        ),
      ),
      body: Consumer<FlightSearchProvider>(
        builder: (context, provider, child) {
          return TabBarView(
            controller: _tabController,
            children: [
              SearchFormWidget(
                tripType: AppConstants.oneWay,
                onSearch: _handleSearch,
              ),
              SearchFormWidget(
                tripType: AppConstants.roundTrip,
                onSearch: _handleSearch,
              ),
              SearchFormWidget(
                tripType: AppConstants.multiCity,
                onSearch: _handleSearch,
              ),
            ],
          );
        },
      ),

    );
  }
}

