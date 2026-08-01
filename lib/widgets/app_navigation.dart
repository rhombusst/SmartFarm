import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/app_export.dart';
import '../theme/app_theme.dart';
import './custom_icon_widget.dart';

// V3 Liquid Glass BottomNav — BackdropFilter blur + frosted surface + animated pill — LOCKED

class _TabSpec {
  final String label;
  final String activeIcon;
  final String inactiveIcon;
  final int? branchIndex; // null = stub tab

  const _TabSpec({
    required this.label,
    required this.activeIcon,
    required this.inactiveIcon,
    this.branchIndex,
  });
}

class AppNavigation extends StatefulWidget {
  final StatefulNavigationShell navigationShell;
  const AppNavigation({required this.navigationShell, super.key});

  @override
  State<AppNavigation> createState() => _AppNavigationState();
}

class _AppNavigationState extends State<AppNavigation> {
  int _selectedVisualIndex = 0;

  static const List<_TabSpec> _tabs = [
    _TabSpec(
      label: 'Home',
      activeIcon: 'home',
      inactiveIcon: 'home_outlined',
      branchIndex: 0,
    ),
    _TabSpec(
      label: 'Health',
      activeIcon: 'favorite',
      inactiveIcon: 'favorite_border',
      branchIndex: null,
    ),
    _TabSpec(
      label: 'Farms',
      activeIcon: 'agriculture',
      inactiveIcon: 'agriculture',
      branchIndex: 1,
    ),
    _TabSpec(
      label: 'Insight',
      activeIcon: 'bar_chart',
      inactiveIcon: 'bar_chart',
      branchIndex: null,
    ),
    _TabSpec(
      label: 'Assistant',
      activeIcon: 'smart_toy',
      inactiveIcon: 'smart_toy',
      branchIndex: null,
    ),
  ];

  void _onTabTapped(int visualIndex) {
    final tab = _tabs[visualIndex];
    if (tab.branchIndex == null) return; // stub tab — silently ignore
    setState(() => _selectedVisualIndex = visualIndex);
    widget.navigationShell.goBranch(
      tab.branchIndex!,
      initialLocation: tab.branchIndex == widget.navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
      child: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            height: 72 + MediaQuery.of(context).padding.bottom,
            decoration: BoxDecoration(
              color: AppTheme.glassWhiteStrong,
              border: const Border(
                top: BorderSide(color: AppTheme.glassBorder, width: 1),
              ),
            ),
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: List.generate(_tabs.length, (i) {
                    final tab = _tabs[i];
                    final isActive = _selectedVisualIndex == i;
                    final isStub = tab.branchIndex == null;
                    return GestureDetector(
                      onTap: () => _onTabTapped(i),
                      behavior: HitTestBehavior.opaque,
                      child: Opacity(
                        opacity: isStub ? 0.4 : 1.0,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeOutCubic,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: isActive
                                ? AppTheme.primaryMuted
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CustomIconWidget(
                                iconName: isActive
                                    ? tab.activeIcon
                                    : tab.inactiveIcon,
                                color: isActive
                                    ? AppTheme.primary
                                    : AppTheme.textMuted,
                                size: 22,
                              ),
                              const SizedBox(height: 4),
                              AnimatedDefaultTextStyle(
                                duration: const Duration(milliseconds: 200),
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: isActive
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                  color: isActive
                                      ? AppTheme.primary
                                      : AppTheme.textMuted,
                                ),
                                child: Text(tab.label),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
