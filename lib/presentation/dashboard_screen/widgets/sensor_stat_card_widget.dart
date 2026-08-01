import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

// Anatomy locked: 2-col grid cards: icon top + title + large colored value + unit + caption

class SensorStatCardWidget extends StatelessWidget {
  final Map<String, dynamic> data;

  const SensorStatCardWidget({required this.data, super.key});

  @override
  Widget build(BuildContext context) {
    final Color color = Color(data['color'] as int);
    final String status = data['status'] as String;
    final isWarning = status == 'warning';
    final isCritical = status == 'critical';

    Color borderColor = AppTheme.glassBorder;
    Color bgColor = AppTheme.glassWhite;
    if (isCritical) {
      borderColor = AppTheme.error.withAlpha(102);
      bgColor = AppTheme.error.withAlpha(20);
    } else if (isWarning) {
      borderColor = AppTheme.warning.withAlpha(102);
      bgColor = AppTheme.warning.withAlpha(20);
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderColor, width: 1),
          ),
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: color.withAlpha(38),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: CustomIconWidget(
                        iconName: data['iconName'] as String,
                        color: color,
                        size: 18,
                      ),
                    ),
                  ),
                  if (isCritical || isWarning)
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: isCritical ? AppTheme.error : AppTheme.warning,
                        shape: BoxShape.circle,
                      ),
                    ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data['title'] as String,
                    style: const TextStyle(
                      color: AppTheme.textMuted,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        data['value'] as String,
                        style: TextStyle(
                          color: isCritical
                              ? AppTheme.error
                              : isWarning
                              ? AppTheme.warning
                              : color,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          fontFeatures: const [FontFeature.tabularFigures()],
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(width: 2),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 3),
                        child: Text(
                          data['unit'] as String,
                          style: TextStyle(
                            color: isCritical
                                ? AppTheme.error
                                : isWarning
                                ? AppTheme.warning
                                : color,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    data['caption'] as String,
                    style: const TextStyle(
                      color: AppTheme.textMuted,
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
