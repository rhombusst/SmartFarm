import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';

class FarmFilterChipsWidget extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onSelected;

  const FarmFilterChipsWidget({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  static const List<Map<String, dynamic>> _filters = [
    {'label': 'All', 'icon': 'apps'},
    {'label': 'Active', 'icon': 'check_circle_outline'},
    {'label': 'Warning', 'icon': 'warning_amber'},
    {'label': 'Harvest Ready', 'icon': 'agriculture'},
    {'label': 'Inactive', 'icon': 'pause_circle_outline'},
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final filter = _filters[i];
          final label = filter['label'] as String;
          final isSelected = selected == label;
          return GestureDetector(
            onTap: () => onSelected(label),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppTheme.primary.withAlpha(51)
                    : AppTheme.glassWhite,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: isSelected ? AppTheme.primary : AppTheme.glassBorder,
                  width: isSelected ? 1.5 : 1,
                ),
              ),
              child: Text(
                label,
                style: TextStyle(
                  color: isSelected ? AppTheme.primary : AppTheme.textMuted,
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
