import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';
import './widgets/active_alerts_widget.dart';
import './widgets/dashboard_greeting_widget.dart';
import './widgets/dashboard_primary_chart_widget.dart';
import './widgets/farm_health_gauge_widget.dart';
import './widgets/farm_metric_detail_card_widget.dart';
import './widgets/sensor_stat_card_widget.dart';
import './widgets/time_filter_chips_widget.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // TODO: Replace with [Riverpod/Bloc] for production
  String _selectedFilter = 'Today';

  static const List<Map<String, dynamic>> _sensorData = [
    {
      'title': 'Soil Moisture',
      'value': '67',
      'unit': '%',
      'caption': 'Field A — Optimal',
      'iconName': 'water_drop',
      'color': 0xFF3B82F6,
      'status': 'normal',
    },
    {
      'title': 'Temperature',
      'value': '28.4',
      'unit': '°C',
      'caption': 'Ambient air temp',
      'iconName': 'thermostat',
      'color': 0xFFF59E0B,
      'status': 'normal',
    },
    {
      'title': 'Humidity',
      'value': '82',
      'unit': '%',
      'caption': 'High — monitor mold',
      'iconName': 'water',
      'color': 0xFF8B5CF6,
      'status': 'warning',
    },
    {
      'title': 'Water Tank',
      'value': '34',
      'unit': '%',
      'caption': 'Refill recommended',
      'iconName': 'propane_tank',
      'color': 0xFFEF4444,
      'status': 'critical',
    },
    {
      'title': 'Soil pH',
      'value': '6.8',
      'unit': 'pH',
      'caption': 'Ideal range 6.5–7.0',
      'iconName': 'science',
      'color': 0xFF10B981,
      'status': 'normal',
    },
    {
      'title': 'Solar Output',
      'value': '4.2',
      'unit': 'kW',
      'caption': 'Battery at 78%',
      'iconName': 'solar_power',
      'color': 0xFFF97316,
      'status': 'normal',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width >= 600;
    return Scaffold(
      backgroundColor: AppTheme.backgroundDark,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: SafeArea(
              bottom: false,
              child: DashboardGreetingWidget(onNotificationTap: () {}),
            ),
          ),
          SliverToBoxAdapter(
            child: TimeFilterChipsWidget(
              selected: _selectedFilter,
              onSelected: (f) => setState(() => _selectedFilter = f),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: const FarmHealthGaugeWidget(),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, i) => SensorStatCardWidget(data: _sensorData[i]),
                childCount: _sensorData.length,
              ),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isTablet ? 3 : 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: isTablet ? 1.4 : 1.25,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: const DashboardPrimaryChartWidget(),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: const ActiveAlertsWidget(),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: const FarmMetricDetailCardWidget(
                title: 'Irrigation Activity',
                iconName: 'water_drop',
                primaryValue: '1,240',
                primaryUnit: 'L today',
                caption: '+18% from yesterday',
                period: 'Last 7 days',
                chartType: MetricChartType.bar,
                data: [420, 680, 510, 790, 1020, 860, 1240],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
              child: const FarmMetricDetailCardWidget(
                title: 'Soil Moisture Trend',
                iconName: 'grass',
                primaryValue: '67',
                primaryUnit: '% avg',
                caption: '+5% from last week',
                period: 'Last 7 days',
                chartType: MetricChartType.line,
                data: [58, 62, 55, 70, 68, 72, 67],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
