import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Farm information section widget displaying farm details with edit functionality
class FarmInfoSectionWidget extends StatelessWidget {
  final Map<String, dynamic> farmerProfile;
  final VoidCallback onEditFarmInfo;

  const FarmInfoSectionWidget({
    Key? key,
    required this.farmerProfile,
    required this.onEditFarmInfo,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Farm Information',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              IconButton(
                onPressed: onEditFarmInfo,
                icon: CustomIconWidget(
                  iconName: 'edit',
                  color: theme.colorScheme.primary,
                  size: 20,
                ),
                style: IconButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary.withValues(
                    alpha: 0.1,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: EdgeInsets.all(8),
                ),
              ),
            ],
          ),

          SizedBox(height: 2.h),

          // Farm Size
          _buildInfoRow(
            context,
            icon: 'landscape',
            label: 'Farm Size',
            value: farmerProfile["farmSize"] as String,
          ),

          SizedBox(height: 1.5.h),

          // Primary Crops
          _buildInfoRow(
            context,
            icon: 'grass',
            label: 'Primary Crops',
            value: (farmerProfile["primaryCrops"] as List).join(', '),
          ),

          SizedBox(height: 1.5.h),

          // Farming Experience
          _buildInfoRow(
            context,
            icon: 'work',
            label: 'Experience',
            value: farmerProfile["experience"] as String,
          ),

          SizedBox(height: 1.5.h),

          // Measurement Unit
          _buildInfoRow(
            context,
            icon: 'straighten',
            label: 'Measurement Unit',
            value: farmerProfile["measurementUnit"] as String,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context, {
    required String icon,
    required String label,
    required String value,
  }) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(2.w),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: CustomIconWidget(
            iconName: icon,
            color: theme.colorScheme.primary,
            size: 20,
          ),
        ),
        SizedBox(width: 3.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              SizedBox(height: 0.3.h),
              Text(
                value,
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
