import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';
import '../../../widgets/status_badge_widget.dart';

class ActiveAlertsWidget extends StatefulWidget {
  const ActiveAlertsWidget({super.key});

  @override
  State<ActiveAlertsWidget> createState() => _ActiveAlertsWidgetState();
}

class _ActiveAlertsWidgetState extends State<ActiveAlertsWidget> {
  // TODO: Replace with [Riverpod/Bloc] for production
  static final List<Map<String, dynamic>> _alertMaps = [
    {
      'id': 'a1',
      'title': 'Water Tank Critical',
      'description': 'Tank at 34% — refill within 6 hours to avoid pump damage',
      'severity': 'critical',
      'iconName': 'propane_tank',
      'time': '12 min ago',
      'dismissed': false,
    },
    {
      'id': 'a2',
      'title': 'High Humidity Detected',
      'description':
          'Field B humidity at 82% — risk of fungal disease on wheat',
      'severity': 'warning',
      'iconName': 'water',
      'time': '1 hr ago',
      'dismissed': false,
    },
    {
      'id': 'a3',
      'title': 'Irrigation Completed',
      'description': 'Field A morning irrigation cycle completed successfully',
      'severity': 'info',
      'iconName': 'check_circle_outline',
      'time': '3 hr ago',
      'dismissed': false,
    },
  ];

  late List<Map<String, dynamic>> _alerts;

  @override
  void initState() {
    super.initState();
    _alerts = List<Map<String, dynamic>>.from(_alertMaps);
  }

  Color _severityColor(String severity) {
    switch (severity) {
      case 'critical':
        return AppTheme.error;
      case 'warning':
        return AppTheme.warning;
      default:
        return AppTheme.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    final visible = _alerts.where((a) => a['dismissed'] == false).toList();
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          decoration: BoxDecoration(
            color: AppTheme.glassWhite,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppTheme.glassBorder),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const CustomIconWidget(
                    iconName: 'notifications_active',
                    color: AppTheme.warning,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Active Alerts',
                    style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  StatusBadgeWidget(
                    label: '${visible.length}',
                    backgroundColor: AppTheme.error.withAlpha(51),
                    textColor: AppTheme.error,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ...visible.map((alert) => _buildAlertRow(alert)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAlertRow(Map<String, dynamic> alert) {
    final color = _severityColor(alert['severity'] as String);
    return Dismissible(
      key: Key(alert['id'] as String),
      direction: DismissDirection.endToStart,
      onDismissed: (_) {
        setState(() => alert['dismissed'] = true);
      },
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 16),
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: AppTheme.error.withAlpha(38),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const CustomIconWidget(
          iconName: 'delete_outline',
          color: AppTheme.error,
          size: 20,
        ),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withAlpha(20),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withAlpha(64)),
        ),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: color.withAlpha(38),
                borderRadius: BorderRadius.circular(9),
              ),
              child: Center(
                child: CustomIconWidget(
                  iconName: alert['iconName'] as String,
                  color: color,
                  size: 16,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    alert['title'] as String,
                    style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    alert['description'] as String,
                    style: const TextStyle(
                      color: AppTheme.textMuted,
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(
              alert['time'] as String,
              style: const TextStyle(color: AppTheme.textMuted, fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }
}
