import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

// Anatomy locked: scattered circular frosted-glass icon containers, Stack layout, varying sizes
// Adapted from Image 1 Screen 1 — organic cluster of farm-domain icons

class OnboardingIconClusterWidget extends StatefulWidget {
  final double height;
  const OnboardingIconClusterWidget({required this.height, super.key});

  @override
  State<OnboardingIconClusterWidget> createState() =>
      _OnboardingIconClusterWidgetState();
}

class _OnboardingIconClusterWidgetState
    extends State<OnboardingIconClusterWidget>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _floatAnimations;

  static const List<_IconItem> _icons = [
    _IconItem('agriculture', Color(0xFF4ADE80), 64, 0.12, 0.22),
    _IconItem('water_drop', Color(0xFF3B82F6), 52, 0.62, 0.10),
    _IconItem('wb_sunny', Color(0xFFF59E0B), 56, 0.35, 0.05),
    _IconItem('grass', Color(0xFF22C55E), 48, 0.78, 0.30),
    _IconItem('thermostat', Color(0xFFEF4444), 44, 0.08, 0.48),
    _IconItem('bug_report', Color(0xFFEC4899), 50, 0.55, 0.38),
    _IconItem('cloud', Color(0xFF8B5CF6), 56, 0.20, 0.62),
    _IconItem('spa', Color(0xFF10B981), 60, 0.70, 0.55),
    _IconItem('science', Color(0xFFF97316), 46, 0.40, 0.68),
    _IconItem('sensors', Color(0xFF06B6D4), 52, 0.85, 0.65),
    _IconItem('local_florist', Color(0xFFD946EF), 44, 0.15, 0.78),
    _IconItem('bolt', Color(0xFFFBBF24), 50, 0.60, 0.80),
  ];

  @override
  void initState() {
    super.initState();
    final random = Random();
    _controllers = List.generate(_icons.length, (i) {
      return AnimationController(
        vsync: this,
        duration: Duration(milliseconds: 2400 + random.nextInt(1200)),
      )..repeat(reverse: true);
    });
    _floatAnimations = _controllers.map((c) {
      return Tween<double>(
        begin: -6,
        end: 6,
      ).animate(CurvedAnimation(parent: c, curve: Curves.easeInOut));
    }).toList();
    // Stagger starts
    for (int i = 0; i < _controllers.length; i++) {
      Future.delayed(Duration(milliseconds: i * 180), () {
        if (mounted) _controllers[i].forward();
      });
    }
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: Stack(
        children: [
          // Glowing orb background
          Positioned.fill(
            child: Center(
              child: Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppTheme.primary.withAlpha(38),
                      AppTheme.primary.withAlpha(13),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          // Floating icons
          ...List.generate(_icons.length, (i) {
            final item = _icons[i];
            return AnimatedBuilder(
              animation: _floatAnimations[i],
              builder: (context, child) {
                return Positioned(
                  left:
                      item.relX * MediaQuery.of(context).size.width -
                      item.size / 2,
                  top: item.relY * widget.height + _floatAnimations[i].value,
                  child: child!,
                );
              },
              child: _GlassIconCircle(
                iconName: item.iconName,
                color: item.color,
                size: item.size,
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _IconItem {
  final String iconName;
  final Color color;
  final double size;
  final double relX;
  final double relY;
  const _IconItem(this.iconName, this.color, this.size, this.relX, this.relY);
}

class _GlassIconCircle extends StatelessWidget {
  final String iconName;
  final Color color;
  final double size;

  const _GlassIconCircle({
    required this.iconName,
    required this.color,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(size / 2),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withAlpha(46),
            border: Border.all(color: color.withAlpha(89), width: 1),
          ),
          child: Center(
            child: CustomIconWidget(
              iconName: iconName,
              color: color,
              size: size * 0.42,
            ),
          ),
        ),
      ),
    );
  }
}
