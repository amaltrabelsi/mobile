import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import '../config/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  Future<void> _onDone(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_completed', true);
    
    if (context.mounted) {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      pages: [
        PageViewModel(
          title: "Welcome to Flight Booking",
          body: "Book your flights easily and securely with the best prices from multiple airlines.",
          image: _buildImage('assets/onboarding1.png', context),
          decoration: _getPageDecoration(),
        ),
        PageViewModel(
          title: "Search Multiple Destinations",
          body: "Search for one-way, round-trip, or multi-city flights with flexible dates and filters.",
          image: _buildImage('assets/onboarding2.png', context),
          decoration: _getPageDecoration(),
        ),
        PageViewModel(
          title: "Real-Time Pricing",
          body: "Get instant price updates with detailed fare breakdown and baggage information.",
          image: _buildImage('assets/onboarding3.png', context),
          decoration: _getPageDecoration(),
        ),
        PageViewModel(
          title: "Manage Your Bookings",
          body: "Track all your bookings in one place. View details, manage passengers, and more.",
          image: _buildImage('assets/onboarding4.png', context),
          decoration: _getPageDecoration(),
        ),
      ],
      onDone: () => _onDone(context),
      onSkip: () => _onDone(context),
      showSkipButton: true,
      skip: const Text('Skip', style: TextStyle(fontWeight: FontWeight.w600)),
      next: const Icon(Icons.arrow_forward),
      done: const Text('Get Started', style: TextStyle(fontWeight: FontWeight.w600)),
      dotsDecorator: DotsDecorator(
        size: const Size.square(10.0),
        activeSize: const Size(20.0, 10.0),
        activeColor: AppTheme.primaryBlue,
        color: Colors.grey.shade300,
        spacing: const EdgeInsets.symmetric(horizontal: 3.0),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25.0),
        ),
      ),
    );
  }

  Widget _buildImage(String assetName, BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          color: AppTheme.primaryBlue.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(
          _getIconForPage(assetName),
          size: 120,
          color: AppTheme.primaryBlue,
        ),
      ),
    );
  }

  IconData _getIconForPage(String assetName) {
    if (assetName.contains('1')) return Icons.flight_takeoff;
    if (assetName.contains('2')) return Icons.search;
    if (assetName.contains('3')) return Icons.attach_money;
    return Icons.book_online;
  }

  PageDecoration _getPageDecoration() {
    return const PageDecoration(
      titleTextStyle: TextStyle(
        fontSize: 28.0,
        fontWeight: FontWeight.w700,
        color: AppTheme.primaryBlue,
      ),
      bodyTextStyle: TextStyle(fontSize: 16.0),
      bodyPadding: EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
      pageColor: Colors.white,
      imagePadding: EdgeInsets.only(top: 100),
    );
  }
}

