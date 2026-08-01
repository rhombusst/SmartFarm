import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

// Anatomy locked: horizontal row of circular icon buttons with labels below, one highlighted/active
// Adapted from Image 2 Screen 3 — StateIconRow — mapped to irrigation states

class IrrigationStateRowWidget extends StatefulWidget {
  const IrrigationStateRowWidget({super.key});

  @override
  State<IrrigationStateRowWidget> createState() =>
      _IrrigationStateRowWidgetState();
}

class _IrrigationStateRowWidgetState extends State<IrrigationStateRowWidget> {
  // TODO: Replace with [Riverpod/Bloc] for production
  int _selectedIndex = 1;

  static const List<Map<String, dynamic>> _states = [
    {'label': 'Off', 'iconName': 'power_settings_new'},
    {'label': 'Auto', 'iconName': 'autorenew'},
    {'label': 'Manual', 'iconName': 'tune'},
    {'label': 'Schedule', 'iconName': 'schedule'},
    {'label': 'Sensor', 'iconName': 'sensors'},
  ];

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            color: AppTheme.glassWhite,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.glassBorder),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'bolt',
                      color: AppTheme.primary,
                      size: 14,
                    ),
                    SizedBox(width: 6),
                    Text(
                      'Irrigation Mode',
                      style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(_states.length, (i) {
                  final state = _states[i];
                  final isActive = _selectedIndex == i;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedIndex = i),
                    child: Column(
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          curve: Curves.easeOutCubic,
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isActive
                                ? AppTheme.primary.withAlpha(51)
                                : AppTheme.glassWhite,
                            border: Border.all(
                              color: isActive
                                  ? AppTheme.primary
                                  : AppTheme.glassBorder,
                              width: isActive ? 1.5 : 1,
                            ),
                          ),
                          child: Center(
                            child: CustomIconWidget(
                              iconName: state['iconName'] as String,
                              color: isActive
                                  ? AppTheme.primary
                                  : AppTheme.textMuted,
                              size: 20,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          state['label'] as String,
                          style: TextStyle(
                            color: isActive
                                ? AppTheme.primary
                                : AppTheme.textMuted,
                            fontSize: 10,
                            fontWeight: isActive
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
