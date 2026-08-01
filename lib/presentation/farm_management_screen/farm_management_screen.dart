import 'dart:ui';

import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_bar_widget.dart';
import '../../widgets/custom_icon_widget.dart';
import '../../widgets/empty_state_widget.dart';
import './widgets/farm_action_grid_widget.dart';
import './widgets/farm_card_widget.dart';
import './widgets/farm_filter_chips_widget.dart';

class FarmModel {
  final String id;
  final String name;
  final String imageUrl;
  final String semanticLabel;
  final double areHectares;
  final int cropCount;
  final double healthPercent;
  final String soilType;
  final String irrigationMethod;
  final String status;
  final String lastUpdated;
  final String location;

  const FarmModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.semanticLabel,
    required this.areHectares,
    required this.cropCount,
    required this.healthPercent,
    required this.soilType,
    required this.irrigationMethod,
    required this.status,
    required this.lastUpdated,
    required this.location,
  });

  factory FarmModel.fromMap(Map<String, dynamic> map) {
    return FarmModel(
      id: map['id'] as String,
      name: map['name'] as String,
      imageUrl: map['imageUrl'] as String,
      semanticLabel: map['semanticLabel'] as String,
      areHectares: (map['areHectares'] as num).toDouble(),
      cropCount: map['cropCount'] as int,
      healthPercent: (map['healthPercent'] as num).toDouble(),
      soilType: map['soilType'] as String,
      irrigationMethod: map['irrigationMethod'] as String,
      status: map['status'] as String,
      lastUpdated: map['lastUpdated'] as String,
      location: map['location'] as String,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'imageUrl': imageUrl,
    'semanticLabel': semanticLabel,
    'areHectares': areHectares,
    'cropCount': cropCount,
    'healthPercent': healthPercent,
    'soilType': soilType,
    'irrigationMethod': irrigationMethod,
    'status': status,
    'lastUpdated': lastUpdated,
    'location': location,
  };
}

class FarmManagementScreen extends StatefulWidget {
  const FarmManagementScreen({super.key});

  @override
  State<FarmManagementScreen> createState() => _FarmManagementScreenState();
}

class _FarmManagementScreenState extends State<FarmManagementScreen> {
  // TODO: Replace with [Riverpod/Bloc] for production
  String _selectedFilter = 'All';
  String _searchQuery = '';
  late List<FarmModel> _farms;

  final List<Map<String, dynamic>> _farmMaps = [
    {
      'id': 'f1',
      'name': 'Krishnapur Main Farm',
      'imageUrl':
          'https://images.unsplash.com/photo-1647241014267-acd61a1ce6a3',
      'semanticLabel':
          'Green wheat field stretching to horizon under blue sky with irrigation channels',
      'areHectares': 12.4,
      'cropCount': 3,
      'healthPercent': 87.0,
      'soilType': 'Black Cotton',
      'irrigationMethod': 'Drip',
      'status': 'active',
      'lastUpdated': '5 min ago',
      'location': 'Nashik, Maharashtra',
    },
    {
      'id': 'f2',
      'name': 'Riverside Paddy Field',
      'imageUrl':
          'https://images.unsplash.com/photo-1708449032277-921cf92f35d8',
      'semanticLabel':
          'Lush green rice paddy terraces with water reflection at golden hour',
      'areHectares': 8.7,
      'cropCount': 1,
      'healthPercent': 62.0,
      'soilType': 'Alluvial',
      'irrigationMethod': 'Flood',
      'status': 'warning',
      'lastUpdated': '2 hr ago',
      'location': 'Kolhapur, Maharashtra',
    },
    {
      'id': 'f3',
      'name': 'Sunset Vegetable Garden',
      'imageUrl':
          'https://images.unsplash.com/photo-1511162224244-62698ccd9240',
      'semanticLabel':
          'Rows of fresh vegetables in greenhouse with sunlight streaming through panels',
      'areHectares': 2.1,
      'cropCount': 7,
      'healthPercent': 94.0,
      'soilType': 'Red Laterite',
      'irrigationMethod': 'Sprinkler',
      'status': 'active',
      'lastUpdated': '20 min ago',
      'location': 'Pune, Maharashtra',
    },
    {
      'id': 'f4',
      'name': 'North Plateau Orchard',
      'imageUrl':
          'https://images.unsplash.com/photo-1728912524683-23789169e260',
      'semanticLabel':
          'Mango orchard with tall trees in rows on gently sloping hillside',
      'areHectares': 5.3,
      'cropCount': 2,
      'healthPercent': 78.0,
      'soilType': 'Sandy Loam',
      'irrigationMethod': 'Drip',
      'status': 'harvest_ready',
      'lastUpdated': '1 hr ago',
      'location': 'Ratnagiri, Maharashtra',
    },
    {
      'id': 'f5',
      'name': 'Sugarcane Eastern Block',
      'imageUrl':
          'https://images.unsplash.com/photo-1640941900493-386f3be7f0ba',
      'semanticLabel':
          'Dense sugarcane plantation with tall green stalks under bright sun',
      'areHectares': 18.9,
      'cropCount': 1,
      'healthPercent': 45.0,
      'soilType': 'Black Cotton',
      'irrigationMethod': 'Canal',
      'status': 'inactive',
      'lastUpdated': '6 hr ago',
      'location': 'Sangli, Maharashtra',
    },
  ];

  @override
  void initState() {
    super.initState();
    _farms = _farmMaps.map(FarmModel.fromMap).toList();
  }

  List<FarmModel> get _filteredFarms {
    return _farms.where((f) {
      final matchesFilter =
          _selectedFilter == 'All' ||
          (_selectedFilter == 'Active' && f.status == 'active') ||
          (_selectedFilter == 'Warning' && f.status == 'warning') ||
          (_selectedFilter == 'Harvest Ready' && f.status == 'harvest_ready') ||
          (_selectedFilter == 'Inactive' && f.status == 'inactive');
      final matchesSearch =
          _searchQuery.isEmpty ||
          f.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          f.location.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesFilter && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width >= 600;
    final filtered = _filteredFarms;

    return Scaffold(
      backgroundColor: AppTheme.backgroundDark,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // TODO: Navigate to add farm flow
        },
        backgroundColor: AppTheme.primary,
        foregroundColor: const Color(0xFF052E16),
        icon: const CustomIconWidget(
          iconName: 'add_rounded',
          color: Color(0xFF052E16),
          size: 20,
        ),
        label: const Text(
          'Add Farm',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            AppBarWidget(
              title: 'Farm Management',
              subtitle: '${_farms.length} farms registered',
              actions: [
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    width: 36,
                    height: 36,
                    margin: const EdgeInsets.only(right: 16),
                    decoration: BoxDecoration(
                      color: AppTheme.glassWhite,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppTheme.glassBorder),
                    ),
                    child: const Center(
                      child: CustomIconWidget(
                        iconName: 'map_outlined',
                        color: AppTheme.textPrimary,
                        size: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(child: _buildSearchBar()),
                  SliverToBoxAdapter(
                    child: FarmFilterChipsWidget(
                      selected: _selectedFilter,
                      onSelected: (f) => setState(() => _selectedFilter = f),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: const FarmActionGridWidget(),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
                    sliver: filtered.isEmpty
                        ? SliverFillRemaining(
                            child: EmptyStateWidget(
                              iconName: 'agriculture',
                              title: 'No Farms Found',
                              message:
                                  'No farms match your current filter. Try adjusting the filter or add a new farm.',
                              actionLabel: 'Add Farm',
                              onAction: () {},
                            ),
                          )
                        : isTablet
                        ? SliverGrid(
                            delegate: SliverChildBuilderDelegate(
                              (context, i) => FarmCardWidget(farm: filtered[i]),
                              childCount: filtered.length,
                            ),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  childAspectRatio: 1.1,
                                ),
                          )
                        : SliverList(
                            delegate: SliverChildBuilderDelegate(
                              (context, i) => Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: FarmCardWidget(farm: filtered[i]),
                              ),
                              childCount: filtered.length,
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              color: AppTheme.glassWhite,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.glassBorder),
            ),
            child: TextField(
              onChanged: (v) => setState(() => _searchQuery = v),
              style: const TextStyle(color: AppTheme.textPrimary, fontSize: 14),
              decoration: const InputDecoration(
                hintText: 'Search farms by name or location…',
                hintStyle: TextStyle(color: AppTheme.textMuted, fontSize: 14),
                prefixIcon: Padding(
                  padding: EdgeInsets.all(12),
                  child: CustomIconWidget(
                    iconName: 'search',
                    color: AppTheme.textMuted,
                    size: 18,
                  ),
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
