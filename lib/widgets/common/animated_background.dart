import 'package:flutter/material.dart';
import '../../config/app_theme.dart';

class AnimatedBackground extends StatelessWidget {
  final Widget child;
  final bool showParticles;

  const AnimatedBackground({
    super.key,
    required this.child,
    this.showParticles = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppTheme.lightGray,
      ),
      child: Stack(
        children: [
          // Gradient background
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppTheme.lightGray,
                  AppTheme.primaryBlue.withValues(alpha: 0.05),
                  AppTheme.lightGray,
                ],
              ),
            ),
          ),
          // Content
          child,
        ],
      ),
    );
  }
}

