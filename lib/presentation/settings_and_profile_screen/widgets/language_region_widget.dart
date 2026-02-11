import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Language and region settings widget for localization preferences
class LanguageRegionWidget extends StatelessWidget {
  final String selectedLanguage;
  final String temperatureUnit;
  final String measurementSystem;
  final ValueChanged<String> onLanguageChanged;
  final ValueChanged<String> onTemperatureUnitChanged;
  final ValueChanged<String> onMeasurementSystemChanged;

  const LanguageRegionWidget({
    Key? key,
    required this.selectedLanguage,
    required this.temperatureUnit,
    required this.measurementSystem,
    required this.onLanguageChanged,
    required this.onTemperatureUnitChanged,
    required this.onMeasurementSystemChanged,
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
          Text(
            'Language & Region',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),

          SizedBox(height: 2.h),

          // Language Selection
          _buildSettingRow(
            context,
            icon: 'language',
            title: 'Language',
            value: selectedLanguage,
            onTap: () => _showLanguageDialog(context),
          ),

          Divider(height: 3.h),

          // Temperature Unit
          _buildSettingRow(
            context,
            icon: 'thermostat',
            title: 'Temperature Unit',
            value: temperatureUnit,
            onTap: () => _showTemperatureDialog(context),
          ),

          Divider(height: 3.h),

          // Measurement System
          _buildSettingRow(
            context,
            icon: 'straighten',
            title: 'Measurement System',
            value: measurementSystem,
            onTap: () => _showMeasurementDialog(context),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingRow(
    BuildContext context, {
    required String icon,
    required String title,
    required String value,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 1.h),
        child: Row(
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
                    title,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 0.3.h),
                  Text(
                    value,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            CustomIconWidget(
              iconName: 'chevron_right',
              color: theme.colorScheme.onSurfaceVariant,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Select Language'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: Text('English'),
              value: 'English',
              groupValue: selectedLanguage,
              onChanged: (value) {
                onLanguageChanged(value!);
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: Text('हिन्दी (Hindi)'),
              value: 'Hindi',
              groupValue: selectedLanguage,
              onChanged: (value) {
                onLanguageChanged(value!);
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: Text('मराठी (Marathi)'),
              value: 'Marathi',
              groupValue: selectedLanguage,
              onChanged: (value) {
                onLanguageChanged(value!);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showTemperatureDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Temperature Unit'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: Text('Celsius (°C)'),
              value: 'Celsius',
              groupValue: temperatureUnit,
              onChanged: (value) {
                onTemperatureUnitChanged(value!);
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: Text('Fahrenheit (°F)'),
              value: 'Fahrenheit',
              groupValue: temperatureUnit,
              onChanged: (value) {
                onTemperatureUnitChanged(value!);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showMeasurementDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Measurement System'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: Text('Metric (km, kg)'),
              value: 'Metric',
              groupValue: measurementSystem,
              onChanged: (value) {
                onMeasurementSystemChanged(value!);
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: Text('Imperial (miles, lbs)'),
              value: 'Imperial',
              groupValue: measurementSystem,
              onChanged: (value) {
                onMeasurementSystemChanged(value!);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
