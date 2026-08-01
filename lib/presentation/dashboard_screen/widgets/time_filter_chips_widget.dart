import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';

// Anatomy locked: horizontal scrollable chip row, selected chip filled

class TimeFilterChipsWidget extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onSelected;

  const TimeFilterChipsWidget({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  static const List<String> _filters = [
    'All Time',
    'Today',
    'Last Week',
    'Last Month',
    'Last Year',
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
          final isSelected = selected == filter;
          return GestureDetector(
            onTap: () => onSelected(filter),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                filter,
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
