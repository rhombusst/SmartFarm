import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/status_badge_widget.dart';
import '../farm_management_screen.dart';

// V1 Rich Data Row list item — status badge + primary + metadata fields + action — LOCKED
// Farm card: image top + name + health badge + metadata row (area, crops, soil, irrigation)

class FarmCardWidget extends StatelessWidget {
  final FarmModel farm;

  const FarmCardWidget({required this.farm, super.key});

  Color _statusColor(String status) {
    switch (status) {
      case 'active':
        return AppTheme.success;
      case 'warning':
        return AppTheme.warning;
      case 'harvest_ready':
        return AppTheme.primary;
      case 'inactive':
        return AppTheme.textMuted;
      default:
        return AppTheme.info;
    }
  }

  String _statusLabel(String status) {
    switch (status) {
      case 'active':
        return 'Active';
      case 'warning':
        return 'Warning';
      case 'harvest_ready':
        return 'Harvest Ready';
      case 'inactive':
        return 'Inactive';
      default:
        return status;
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _statusColor(farm.status);

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            color: AppTheme.glassWhite,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: farm.status == 'warning'
                  ? AppTheme.warning.withAlpha(77)
                  : AppTheme.glassBorder,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image top — full bleed with status overlay
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                    child: CustomImageWidget(
                      imageUrl: farm.imageUrl,
                      width: double.infinity,
                      height: 130,
                      fit: BoxFit.cover,
                      semanticLabel: farm.semanticLabel,
                    ),
                  ),
                  // Gradient overlay
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              AppTheme.backgroundDark.withAlpha(179),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Status badge top-right
                  Positioned(
                    top: 10,
                    right: 10,
                    child: StatusBadgeWidget(
                      label: _statusLabel(farm.status),
                      backgroundColor: statusColor.withAlpha(51),
                      textColor: statusColor,
                    ),
                  ),
                  // Health score bottom-left
                  Positioned(
                    bottom: 10,
                    left: 12,
                    child: Row(
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: farm.healthPercent >= 80
                                ? AppTheme.success
                                : farm.healthPercent >= 60
                                ? AppTheme.warning
                                : AppTheme.error,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          '${farm.healthPercent.toInt()}% Health',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              // Content section
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            farm.name,
                            style: const TextStyle(
                              color: AppTheme.textPrimary,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.2,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: const CustomIconWidget(
                            iconName: 'more_horiz',
                            color: AppTheme.textMuted,
                            size: 18,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const CustomIconWidget(
                          iconName: 'location_on',
                          color: AppTheme.textMuted,
                          size: 12,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          farm.location,
                          style: const TextStyle(
                            color: AppTheme.textMuted,
                            fontSize: 11,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          farm.lastUpdated,
                          style: const TextStyle(
                            color: AppTheme.textMuted,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Metadata row
                    Row(
                      children: [
                        _buildMetaChip(
                          '${farm.areHectares} ha',
                          'straighten',
                          AppTheme.info,
                        ),
                        const SizedBox(width: 6),
                        _buildMetaChip(
                          '${farm.cropCount} crops',
                          'grass',
                          AppTheme.primary,
                        ),
                        const SizedBox(width: 6),
                        _buildMetaChip(
                          farm.irrigationMethod,
                          'water_drop',
                          AppTheme.info,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    // Soil type + action row
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.secondary.withAlpha(26),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: AppTheme.secondary.withAlpha(51),
                            ),
                          ),
                          child: Row(
                            children: [
                              const CustomIconWidget(
                                iconName: 'layers',
                                color: AppTheme.secondary,
                                size: 11,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                farm.soilType,
                                style: const TextStyle(
                                  color: AppTheme.secondary,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.primary.withAlpha(38),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: AppTheme.primary.withAlpha(77),
                              ),
                            ),
                            child: Row(
                              children: [
                                const CustomIconWidget(
                                  iconName: 'open_in_new',
                                  color: AppTheme.primary,
                                  size: 12,
                                ),
                                const SizedBox(width: 4),
                                const Text(
                                  'View Details',
                                  style: TextStyle(
                                    color: AppTheme.primary,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetaChip(String label, String iconName, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: color.withAlpha(26),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withAlpha(51)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomIconWidget(iconName: iconName, color: color, size: 10),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
