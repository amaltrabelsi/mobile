import 'package:flutter/material.dart';
import 'dart:math' as math;

class GlobeWidget extends StatelessWidget {
  final double size;
  final Color color;
  final double rotation;

  const GlobeWidget({
    super.key,
    required this.size,
    required this.color,
    required this.rotation,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _GlobePainter(color: color, rotation: rotation),
    );
  }
}

class _GlobePainter extends CustomPainter {
  final Color color;
  final double rotation;

  _GlobePainter({required this.color, required this.rotation});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // 1. Draw Sphere Background with Gradient (Depth)
    final bgPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          color.withValues(alpha: 0.6),
          color,
          color.withBlue((color.b * 255.0).round() & 0xff + 20).withRed((color.r * 255.0).round() & 0xff - 20), // Darker shadow
        ],
        stops: const [0.0, 0.7, 1.0],
        center: const Alignment(-0.4, -0.4),
      ).createShader(Rect.fromCircle(center: center, radius: radius));

    canvas.drawCircle(center, radius, bgPaint);

    // 2. Draw Grid Lines
    final linePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    // Parallels (Latitude)
    for (int i = 1; i < 6; i++) {
      // Calculate vertical position
      final y = center.dy - radius + (2 * radius * i / 6);
      // Calculate width at this latitude
      final chordLength = 2 * math.sqrt(math.pow(radius, 2) - math.pow(y - center.dy, 2));
      
      // Draw straight lines for parallels in 2D projection (simplified)
      // Or draw slight curves to simulate perspective
      final path = Path();
      path.moveTo(center.dx - chordLength / 2, y);
      path.quadraticBezierTo(center.dx, y + (y > center.dy ? 5 : -5), center.dx + chordLength / 2, y);
      canvas.drawPath(path, linePaint);
    }

    // Meridians (Longitude) - Rotating
    // We draw ellipses that change width based on rotation
    for (int i = 0; i < 6; i++) {
      final offsetRotation = rotation + (i * math.pi / 3);
      
      // Calculate width factor (-1 to 1) based on rotation
      final widthFactor = math.cos(offsetRotation);
      
      final rect = Rect.fromCenter(
        center: center,
        width: radius * 2 * widthFactor,
        height: radius * 2,
      );
      
      canvas.drawOval(rect, linePaint);
    }
    
    // 3. Draw Atmosphere Glow
    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.white.withValues(alpha: 0.0),
          color.withValues(alpha: 0.3),
        ],
        stops: const [0.8, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: radius + 5));
      
    canvas.drawCircle(center, radius + 5, glowPaint);
  }

  @override
  bool shouldRepaint(covariant _GlobePainter oldDelegate) =>
      oldDelegate.rotation != rotation || oldDelegate.color != color;
}

