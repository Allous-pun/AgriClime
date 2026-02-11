import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/app_settings_widget.dart';
import './widgets/farm_info_section_widget.dart';
import './widgets/help_support_widget.dart';
import './widgets/language_region_widget.dart';
import './widgets/location_settings_widget.dart';
import './widgets/notification_preferences_widget.dart';
import './widgets/privacy_section_widget.dart';
import './widgets/profile_header_widget.dart';

/// Settings and Profile Screen for AgriClime application
/// Enables farmers to manage account information and app preferences
/// Accessible via tab bar navigation with organized sections
class SettingsAndProfileScreen extends StatefulWidget {
  const SettingsAndProfileScreen({Key? key}) : super(key: key);

  @override
  State<SettingsAndProfileScreen> createState() =>
      _SettingsAndProfileScreenState();
}

class _SettingsAndProfileScreenState extends State<SettingsAndProfileScreen> {
  // Mock farmer profile data
  final Map<String, dynamic> _farmerProfile = {
    "name": "Rajesh Kumar",
    "location": "Pune District, Maharashtra",
    "farmSize": "5 acres",
    "primaryCrops": ["Rice", "Wheat", "Sugarcane"],
    "experience": "15 years",
    "measurementUnit": "Metric",
    "profileImage":
        "https://img.rocket.new/generatedImages/rocket_gen_img_1d7437585-1763294112440.png",
    "semanticLabel":
        "Profile photo of a middle-aged Indian farmer wearing a white shirt and turban, standing in a green agricultural field",
  };

  // Notification preferences state
  bool _weatherAlerts = true;
  bool _farmingReminders = true;
  bool _communityUpdates = false;
  bool _marketingCommunications = false;

  // App settings state
  bool _autoSync = true;
  String _cacheSize = "125 MB";
  String _dataUsage = "Wi-Fi only";

  // Language and region settings
  String _selectedLanguage = "English";
  String _temperatureUnit = "Celsius";
  String _measurementSystem = "Metric";

  // Loading state
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        // Custom AppBar content
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            boxShadow: [
              BoxShadow(
                color: theme.shadowColor.withValues(alpha: 0.1),
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: SafeArea(
            bottom: false,
            child: Row(
              children: [
                CustomIconWidget(
                  iconName: 'settings',
                  color: theme.colorScheme.primary,
                  size: 28,
                ),
                SizedBox(width: 3.w),
                Text(
                  'Settings & Profile',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),

        // Scrollable content
        Expanded(
          child: _isLoading
              ? Center(
                  child: CircularProgressIndicator(
                    color: theme.colorScheme.primary,
                  ),
                )
              : SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      SizedBox(height: 2.h),

                      // Profile Header Section
                      ProfileHeaderWidget(
                        farmerProfile: _farmerProfile,
                        onEditProfile: _handleEditProfile,
                      ),

                      SizedBox(height: 2.h),

                      // Farm Information Section
                      FarmInfoSectionWidget(
                        farmerProfile: _farmerProfile,
                        onEditFarmInfo: _handleEditFarmInfo,
                      ),

                      SizedBox(height: 2.h),

                      // Location Settings Section
                      LocationSettingsWidget(
                        currentLocation: _farmerProfile["location"] as String,
                        onLocationUpdate: _handleLocationUpdate,
                      ),

                      SizedBox(height: 2.h),

                      // Notification Preferences Section
                      NotificationPreferencesWidget(
                        weatherAlerts: _weatherAlerts,
                        farmingReminders: _farmingReminders,
                        communityUpdates: _communityUpdates,
                        marketingCommunications: _marketingCommunications,
                        onWeatherAlertsChanged: (value) =>
                            setState(() => _weatherAlerts = value),
                        onFarmingRemindersChanged: (value) =>
                            setState(() => _farmingReminders = value),
                        onCommunityUpdatesChanged: (value) =>
                            setState(() => _communityUpdates = value),
                        onMarketingChanged: (value) =>
                            setState(() => _marketingCommunications = value),
                      ),

                      SizedBox(height: 2.h),

                      // App Settings Section
                      AppSettingsWidget(
                        autoSync: _autoSync,
                        cacheSize: _cacheSize,
                        dataUsage: _dataUsage,
                        onAutoSyncChanged: (value) =>
                            setState(() => _autoSync = value),
                        onClearCache: _handleClearCache,
                        onDataUsageChanged: _handleDataUsageChange,
                      ),

                      SizedBox(height: 2.h),

                      // Language and Region Section
                      LanguageRegionWidget(
                        selectedLanguage: _selectedLanguage,
                        temperatureUnit: _temperatureUnit,
                        measurementSystem: _measurementSystem,
                        onLanguageChanged: (value) =>
                            setState(() => _selectedLanguage = value),
                        onTemperatureUnitChanged: (value) =>
                            setState(() => _temperatureUnit = value),
                        onMeasurementSystemChanged: (value) =>
                            setState(() => _measurementSystem = value),
                      ),

                      SizedBox(height: 2.h),

                      // Privacy Section
                      PrivacySectionWidget(
                        onManageDataSharing: _handleManageDataSharing,
                        onDeleteAccount: _handleDeleteAccount,
                      ),

                      SizedBox(height: 2.h),

                      // Help and Support Section
                      HelpSupportWidget(
                        onFAQTap: _handleFAQTap,
                        onContactSupport: _handleContactSupport,
                        onSubmitFeedback: _handleSubmitFeedback,
                      ),

                      SizedBox(height: 3.h),

                      // Logout Button
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: SizedBox(
                          width: double.infinity,
                          height: 6.h,
                          child: ElevatedButton(
                            onPressed: _handleLogout,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: theme.colorScheme.error,
                              foregroundColor: theme.colorScheme.onError,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CustomIconWidget(
                                  iconName: 'logout',
                                  color: theme.colorScheme.onError,
                                  size: 24,
                                ),
                                SizedBox(width: 2.w),
                                Text(
                                  'Logout',
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    color: theme.colorScheme.onError,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 3.h),
                    ],
                  ),
                ),
        ),
      ],
    );
  }

  // Handler methods
  void _handleEditProfile() {
    _showSuccessMessage('Profile editing feature coming soon');
  }

  void _handleEditFarmInfo() {
    _showSuccessMessage('Farm info editing feature coming soon');
  }

  void _handleLocationUpdate() {
    _showSuccessMessage('Location update feature coming soon');
  }

  void _handleClearCache() {
    setState(() {
      _isLoading = true;
    });

    Future.delayed(Duration(seconds: 1), () {
      setState(() {
        _cacheSize = "0 MB";
        _isLoading = false;
      });
      _showSuccessMessage('Cache cleared successfully');
    });
  }

  void _handleDataUsageChange() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Data Usage Settings'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text('Wi-Fi only'),
              leading: Radio<String>(
                value: 'Wi-Fi only',
                groupValue: _dataUsage,
                onChanged: (value) {
                  setState(() => _dataUsage = value!);
                  Navigator.pop(context);
                },
              ),
            ),
            ListTile(
              title: Text('Wi-Fi and Mobile Data'),
              leading: Radio<String>(
                value: 'Wi-Fi and Mobile Data',
                groupValue: _dataUsage,
                onChanged: (value) {
                  setState(() => _dataUsage = value!);
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleManageDataSharing() {
    _showSuccessMessage('Data sharing settings coming soon');
  }

  void _handleDeleteAccount() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Account'),
        content: Text(
          'Are you sure you want to delete your account? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showSuccessMessage('Account deletion request submitted');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _handleFAQTap() {
    _showSuccessMessage('FAQ section coming soon');
  }

  void _handleContactSupport() {
    _showSuccessMessage('Contact support feature coming soon');
  }

  void _handleSubmitFeedback() {
    _showSuccessMessage('Feedback submission feature coming soon');
  }

  void _handleLogout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Logout'),
        content: Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.of(
                context,
                rootNavigator: true,
              ).pushNamedAndRemoveUntil('/splash-screen', (route) => false);
            },
            child: Text('Logout'),
          ),
        ],
      ),
    );
  }

  void _showSuccessMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
      ),
    );
  }
}
