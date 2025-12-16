import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../config/app_theme.dart';

class SkyExplorerLoadingScreen extends StatefulWidget {
  final String message;

  const SkyExplorerLoadingScreen({
    super.key,
    this.message = 'Recherche des meilleurs vols...',
  });

  @override
  State<SkyExplorerLoadingScreen> createState() => _SkyExplorerLoadingScreenState();
}

class _SkyExplorerLoadingScreenState extends State<SkyExplorerLoadingScreen>
    with TickerProviderStateMixin {
  late AnimationController _radarController;
  late AnimationController _planeController;
  
  // Rotating tips/quotes
  final List<String> _travelQuotes = [
    "Voyager, c'est vivre.",
    "L'aventure en vaut la peine.",
    "Le monde est un livre...",
    "Explorez sans limites.",
    "Prêt au décollage ?",
  ];
  
  int _currentQuoteIndex = 0;

  @override
  void initState() {
    super.initState();
    
    // Radar rotation
    _radarController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    // Plane orbit/movement
    _planeController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
    
    // Cycle quotes every 4 seconds
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 4));
      if (mounted) {
        setState(() {
          _currentQuoteIndex = (_currentQuoteIndex + 1) % _travelQuotes.length;
        });
        return true;
      }
      return false;
    });
  }

  @override
  void dispose() {
    _radarController.dispose();
    _planeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.deepNavy,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 1. Grid Background
          CustomPaint(
            painter: _RadarGridPainter(color: Colors.white.withOpacity(0.05)),
            size: Size.infinite,
          ),
          
          // 2. Central Radar Rings
          Center(
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
              ),
            ),
          ),
          Center(
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
              ),
            ),
          ),
          
          // 3. Radar Sweep Gradient
          Center(
            child: AnimatedBuilder(
              animation: _radarController,
              builder: (context, child) {
                return Transform.rotate(
                  angle: _radarController.value * 2 * math.pi,
                  child: Container(
                    width: 300,
                    height: 300,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: SweepGradient(
                        center: Alignment.center,
                        startAngle: 0.0,
                        endAngle: math.pi / 2, // Quarter circle sweep
                        colors: [
                          AppTheme.primaryBlue.withOpacity(0.0),
                          AppTheme.primaryBlue.withOpacity(0.4),
                        ],
                        stops: const [0.0, 1.0],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // 4. Orbiting Plane Icon
          Center(
            child: AnimatedBuilder(
              animation: _planeController,
              builder: (context, child) {
                // Orbit radius 100
                final angle = _planeController.value * 2 * math.pi;
                final radius = 100.0;
                final dx = math.cos(angle) * radius;
                final dy = math.sin(angle) * radius;

                return Transform.translate(
                  offset: Offset(dx, dy),
                  child: Transform.rotate(
                    angle: angle + math.pi / 2, // Face forward
                    child: const Icon(
                      Icons.flight,
                      color: AppTheme.sunsetOrange,
                      size: 28,
                      shadows: [
                         BoxShadow(
                           color: AppTheme.sunsetOrange,
                           blurRadius: 10,
                         )
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // 5. Center Branding
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.public, color: Colors.white.withOpacity(0.8), size: 40),
                const SizedBox(height: 8),
                Text(
                  "SKY EXPLORER",
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    letterSpacing: 1.5,
                    fontSize: 12,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),

          // 6. Bottom Status & Quotes
          Positioned(
            bottom: 60,
            left: 0,
            right: 0,
            child: Column(
              children: [
                // Animated Quote Switcher
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  child: Text(
                    _travelQuotes[_currentQuoteIndex],
                    key: ValueKey<int>(_currentQuoteIndex),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 20),
                // Loading Bar
                SizedBox(
                  width: 140,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: const LinearProgressIndicator(
                      minHeight: 3,
                      backgroundColor: Colors.white12,
                      valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryBlue),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  widget.message,
                  style: const TextStyle(
                    color: Colors.white38,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RadarGridPainter extends CustomPainter {
  final Color color;
  _RadarGridPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;
      
    final centerX = size.width / 2;
    final centerY = size.height / 2;
    
    // Draw crosshairs
    canvas.drawLine(Offset(0, centerY), Offset(size.width, centerY), paint);
    canvas.drawLine(Offset(centerX, 0), Offset(centerX, size.height), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
