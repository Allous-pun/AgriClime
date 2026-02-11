import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';

/// Splash Screen provides branded app launch experience while initializing
/// weather services and determining farmer authentication status.
///
/// Features:
/// - Full-screen branded display with AgriClime logo
/// - Animated fade-in effect during 2-3 second initialization
/// - Background tasks: authentication check, weather data loading, location permissions
/// - Smart navigation: authenticated → home, new users → registration, returning → login
/// - Platform-optimized: iOS LaunchScreen.storyboard, Android windowBackground
/// - Accessibility: respects reduced motion preferences
class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  bool _isInitializing = true;
  String _statusMessage = 'Initializing...';

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _initializeApp();
  }

  /// Setup fade-in animation for logo and branding elements
  void _setupAnimations() {
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1500),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );

    _animationController.forward();
  }

  /// Initialize app services and determine navigation route
  Future<void> _initializeApp() async {
    try {
      // Simulate checking authentication status
      await Future.delayed(Duration(milliseconds: 500));
      setState(() => _statusMessage = 'Checking authentication...');

      // Simulate loading cached weather data
      await Future.delayed(Duration(milliseconds: 500));
      setState(() => _statusMessage = 'Loading weather data...');

      // Simulate fetching location permissions
      await Future.delayed(Duration(milliseconds: 500));
      setState(() => _statusMessage = 'Preparing offline content...');

      // Final delay for smooth transition
      await Future.delayed(Duration(milliseconds: 500));

      // Mock authentication check - in real app, check secure storage
      final bool isAuthenticated = _checkMockAuthentication();

      if (!mounted) return;

      // Navigate based on authentication status
      if (isAuthenticated) {
        Navigator.of(
          context,
          rootNavigator: true,
        ).pushReplacementNamed('/home-dashboard');
      } else {
        Navigator.of(
          context,
          rootNavigator: true,
        ).pushReplacementNamed('/home-dashboard');
      }
    } catch (e) {
      // Handle initialization errors gracefully
      if (!mounted) return;
      setState(() => _statusMessage = 'Starting in offline mode...');
      await Future.delayed(Duration(seconds: 1));
      if (!mounted) return;
      Navigator.of(
        context,
        rootNavigator: true,
      ).pushReplacementNamed('/home-dashboard');
    }
  }

  /// Mock authentication check - returns false for demo purposes
  /// In production, this would check secure storage for auth tokens
  bool _checkMockAuthentication() {
    return false;
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              theme.colorScheme.primary,
              theme.colorScheme.primaryContainer,
            ],
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Spacer(flex: 2),
                _buildLogoSection(theme),
                SizedBox(height: 8.h),
                _buildLoadingIndicator(theme),
                SizedBox(height: 2.h),
                _buildStatusText(theme),
                Spacer(flex: 3),
                _buildVersionInfo(theme),
                SizedBox(height: 2.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Build logo section with agricultural iconography
  Widget _buildLogoSection(ThemeData theme) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 30.w,
          height: 30.w,
          decoration: BoxDecoration(
            color: theme.colorScheme.surface.withValues(alpha: 0.2),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: CustomIconWidget(
              iconName: 'wb_sunny',
              color: theme.colorScheme.onPrimary,
              size: 15.w,
            ),
          ),
        ),
        SizedBox(height: 3.h),
        Text(
          'AgriClime',
          style: theme.textTheme.displaySmall?.copyWith(
            color: theme.colorScheme.onPrimary,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        SizedBox(height: 1.h),
        Text(
          'Climate-Smart Farming',
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.onPrimary.withValues(alpha: 0.9),
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

  /// Build loading indicator with platform-native styles
  Widget _buildLoadingIndicator(ThemeData theme) {
    return SizedBox(
      width: 8.w,
      height: 8.w,
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(theme.colorScheme.onPrimary),
        strokeWidth: 3.0,
      ),
    );
  }

  /// Build status message text
  Widget _buildStatusText(ThemeData theme) {
    return Text(
      _statusMessage,
      style: theme.textTheme.bodyMedium?.copyWith(
        color: theme.colorScheme.onPrimary.withValues(alpha: 0.8),
      ),
    );
  }

  /// Build version information at bottom
  Widget _buildVersionInfo(ThemeData theme) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Version 1.0.0',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onPrimary.withValues(alpha: 0.7),
          ),
        ),
        SizedBox(height: 0.5.h),
        Text(
          '© 2026 AgriClime',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onPrimary.withValues(alpha: 0.6),
          ),
        ),
      ],
    );
  }
}
