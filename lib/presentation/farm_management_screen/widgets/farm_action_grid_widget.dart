import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

// Anatomy locked: 2×2 grid of rounded tiles, title + icon each
// Adapted from Image 2 Screen 3 — ActionTileGrid

class FarmActionGridWidget extends StatelessWidget {
  const FarmActionGridWidget({super.key});

  static const List<Map<String, dynamic>> _actions = [
    {'title': 'Add Farm', 'iconName': 'add_location_alt', 'color': 0xFF4ADE80},
    {'title': 'Disease Scan', 'iconName': 'biotech', 'color': 0xFFEF4444},
    {'title': 'Irrigation', 'iconName': 'water_drop', 'color': 0xFF3B82F6},
    {'title': 'Reports', 'iconName': 'bar_chart', 'color': 0xFFF59E0B},
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 4,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: 0.95,
      children: _actions.map((action) {
        final color = Color(action['color'] as int);
        return GestureDetector(
          onTap: () {},
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(
                decoration: BoxDecoration(
                  color: color.withAlpha(26),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: color.withAlpha(64), width: 1),
                ),
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 8,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: color.withAlpha(38),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: CustomIconWidget(
                          iconName: action['iconName'] as String,
                          color: color,
                          size: 20,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      action['title'] as String,
                      style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        height: 1.2,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
