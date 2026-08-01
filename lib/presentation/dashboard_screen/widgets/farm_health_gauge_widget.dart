import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';

// Anatomy locked: full-width card, gradient background, centered radial gauge, % value overlay, subtitle

class FarmHealthGaugeWidget extends StatefulWidget {
  const FarmHealthGaugeWidget({super.key});

  @override
  State<FarmHealthGaugeWidget> createState() => _FarmHealthGaugeWidgetState();
}

class _FarmHealthGaugeWidgetState extends State<FarmHealthGaugeWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _gaugeAnimation;

  static const double _healthScore = 0.70; // 72%

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _gaugeAnimation = Tween<double>(
      begin: 0,
      end: _healthScore,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          height: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppTheme.primaryContainer,
                const Color(0xFF0D2B18),
                const Color(0xFF0A1A0C),
              ],
            ),
            border: Border.all(color: AppTheme.glassBorder, width: 1),
          ),
          child: Stack(
            children: [
              // Background glow
              Positioned(
                top: -40,
                right: -40,
                child: Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        AppTheme.primary.withAlpha(38),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  // Left: gauge
                  Expanded(
                    flex: 5,
                    child: AnimatedBuilder(
                      animation: _gaugeAnimation,
                      builder: (context, child) {
                        return CustomPaint(
                          painter: _GaugePainter(
                            progress: _gaugeAnimation.value,
                            primaryColor: AppTheme.primary,
                            trackColor: AppTheme.glassWhite,
                          ),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const SizedBox(height: 20),
                                Text(
                                  '${(_gaugeAnimation.value * 100).toInt()}%',
                                  style: const TextStyle(
                                    color: AppTheme.textPrimary,
                                    fontSize: 36,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -1,
                                    fontFeatures: [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                                ),
                                const Text(
                                  'Farm Health',
                                  style: TextStyle(
                                    color: AppTheme.textMuted,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  // Right: quick stats
                  Expanded(
                    flex: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Farm Stability Index',
                            style: TextStyle(
                              color: AppTheme.textMuted,
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 16),
                          _buildQuickStat('🌡️', '28.4°C', 'Temperature'),
                          const SizedBox(height: 10),
                          _buildQuickStat('💧', '67%', 'Soil Moisture'),
                          const SizedBox(height: 10),
                          _buildQuickStat('🌤️', '15%', 'Rain Prob.'),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickStat(String emoji, String value, String label) {
    return Row(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 14)),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: const TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w600,
                fontFeatures: [FontFeature.tabularFigures()],
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                color: AppTheme.textMuted,
                fontSize: 10,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _GaugePainter extends CustomPainter {
  final double progress;
  final Color primaryColor;
  final Color trackColor;

  _GaugePainter({
    required this.progress,
    required this.primaryColor,
    required this.trackColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.62);
    final radius = size.width * 0.38;
    const startAngle = pi * 0.75;
    const sweepAngle = pi * 1.5;

    final trackPaint = Paint()
      ..color = trackColor
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      trackPaint,
    );

    // Color changes based on progress
    final Color gaugeColor = progress > 0.7
        ? const Color(0xFF4ADE80)
        : progress > 0.4
        ? const Color(0xFFF59E0B)
        : const Color(0xFFEF4444);

    final progressPaint = Paint()
      ..color = gaugeColor
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle * progress,
      false,
      progressPaint,
    );

    // Tick marks
    final tickPaint = Paint()
      ..color = trackColor.withAlpha(128)
      ..strokeWidth = 1.5;

    for (int i = 0; i <= 10; i++) {
      final angle = startAngle + (sweepAngle / 10) * i;
      final outerPoint = Offset(
        center.dx + (radius + 6) * cos(angle),
        center.dy + (radius + 6) * sin(angle),
      );
      final innerPoint = Offset(
        center.dx + (radius - 6) * cos(angle),
        center.dy + (radius - 6) * sin(angle),
      );
      canvas.drawLine(outerPoint, innerPoint, tickPaint);
    }
  }

  @override
  bool shouldRepaint(_GaugePainter old) => old.progress != progress;
}
