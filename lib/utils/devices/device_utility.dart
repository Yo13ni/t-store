// lib/utils/device_utility.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher_string.dart';

class TDeviceUtils {
  TDeviceUtils._();

  /// Hide keyboard
  static void hideKeyboard(BuildContext context) {
    FocusScope.of(context).unfocus();
  }

  /// Check if keyboard is visible
  static Future<bool> isKeyboardVisible(BuildContext context) async {
    return View.of(context).viewInsets.bottom > 0;
  }

  /// Get screen width
  static double getScreenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  /// Get screen height
  static double getScreenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  /// Get screen size
  static Size getScreenSize(BuildContext context) {
    return MediaQuery.of(context).size;
  }

  /// Get pixel ratio
  static double getPixelRatio(BuildContext context) {
    return MediaQuery.of(context).devicePixelRatio;
  }

  /// Get status bar height
  static double getStatusBarHeight(BuildContext context) {
    return MediaQuery.of(context).padding.top;
  }

  /// Get bottom navigation bar height
  static double getBottomNavigationBarHeight() {
    return kBottomNavigationBarHeight;
  }

  /// Get safe area padding
  static EdgeInsets getSafeAreaPadding(BuildContext context) {
    return MediaQuery.of(context).padding;
  }

  /// Check if device is tablet
  static bool isTablet(BuildContext context) {
    final shortestSide = getScreenSize(context).shortestSide;
    return shortestSide > 600;
  }

  /// Check if device is phone
  static bool isPhone(BuildContext context) {
    return !isTablet(context);
  }

  /// Check if device is in landscape mode
  static bool isLandscape(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.landscape;
  }

  /// Check if device is in portrait mode
  static bool isPortrait(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.portrait;
  }

  /// Get platform brightness
  static Brightness getPlatformBrightness(BuildContext context) {
    return MediaQuery.of(context).platformBrightness;
  }

  /// Check if dark mode is enabled
  static bool isDarkMode(BuildContext context) {
    return getPlatformBrightness(context) == Brightness.dark;
  }

  /// Check if light mode is enabled
  static bool isLightMode(BuildContext context) {
    return getPlatformBrightness(context) == Brightness.light;
  }

  /// Vibrate device
  static Future<void> vibrate(Duration duration) async {
    if (Platform.isIOS || Platform.isAndroid) {
      await HapticFeedback.vibrate();
      await Future.delayed(duration);
    }
  }

  /// Set preferred orientations
  static Future<void> setPreferredOrientations(List<DeviceOrientation> orientations) async {
    await SystemChrome.setPreferredOrientations(orientations);
  }

 

  /// Set status bar brightness

  /// Set navigation bar color

  /// Set full screen mode
  static Future<void> setFullScreen(bool enabled) async {
    if (enabled) {
      await SystemChrome.setEnabledSystemUIMode(
        SystemUiMode.immersiveSticky,
      );
    } else {
      await SystemChrome.setEnabledSystemUIMode(
        SystemUiMode.edgeToEdge,
      );
    }
  }


  /// Get device info
  static String getPlatform() {
    return Platform.operatingSystem;
  }

  /// Check if iOS
  static bool isIOS() {
    return Platform.isIOS;
  }

  /// Check if Android
  static bool isAndroid() {
    return Platform.isAndroid;
  }

  /// Check if web
  static bool isWeb() {
    return !Platform.isAndroid && !Platform.isIOS;
  }

  static void launchURL(String url) async {
    
    if (await canLaunchUrlString(url)) {
      await launchUrlString(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  /// Get device physical size (approximate)
  static String getDeviceSize(BuildContext context) {
    final width = getScreenWidth(context);
    if (width < 600) {
      return 'Small Phone';
    } else if (width < 900) {
      return 'Large Phone';
    } else if (width < 1200) {
      return 'Small Tablet';
    } else {
      return 'Large Tablet';
    }
  }

  /// Check if device has notch
  static bool hasNotch(BuildContext context) {
    return getStatusBarHeight(context) > 24;
  }

  /// Get keyboard height
  static double getKeyboardHeight(BuildContext context) {
    return MediaQuery.of(context).viewInsets.bottom;
  }

  /// Get text scale factor
  static double getTextScaleFactor(BuildContext context) {
    return MediaQuery.of(context).textScaleFactor;
  }

  /// Get device aspect ratio
  static double getAspectRatio(BuildContext context) {
    return getScreenWidth(context) / getScreenHeight(context);
  }

  /// Check if device is in low power mode (iOS only)
  static bool isLowPowerMode() {
    // Note: This requires additional platform-specific implementation
    // For now, return false as placeholder
    return false;
  }

  /// Get device scale factor for responsive design
  static double getScaleFactor(BuildContext context) {
    final width = getScreenWidth(context);
    if (width < 360) return 0.8;
    if (width < 400) return 0.9;
    if (width > 1000) return 1.2;
    return 1.0;
  }

  /// Check if device is in split screen mode (Android only)
  static bool isInSplitScreenMode(BuildContext context) {
    // Note: This requires additional platform-specific implementation
    // For now, return false as placeholder
    return false;
  }

  /// Get system gesture insets (for edge-to-edge apps)
  static EdgeInsets getGestureInsets(BuildContext context) {
    return EdgeInsets.fromViewPadding(
      View.of(context).viewInsets,
      View.of(context).devicePixelRatio,
    );
  }

  /// Check if device supports haptic feedback
  static bool supportsHapticFeedback() {
    return Platform.isIOS || Platform.isAndroid;
  }

  /// Trigger haptic feedback based on type
  static Future<void> hapticFeedback(HapticFeedbackType type) async {
    if (!supportsHapticFeedback()) return;

    switch (type) {
      case HapticFeedbackType.lightImpact:
        await HapticFeedback.lightImpact();
        break;
      case HapticFeedbackType.mediumImpact:
        await HapticFeedback.mediumImpact();
        break;
      case HapticFeedbackType.heavyImpact:
        await HapticFeedback.heavyImpact();
        break;
      case HapticFeedbackType.selectionClick:
        await HapticFeedback.selectionClick();
        break;
      case HapticFeedbackType.vibrate:
        await HapticFeedback.vibrate();
        break;
    }
  }

  /// Set clipboard text
  static Future<void> setClipboardText(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
  }

  /// Get clipboard text
  static Future<String?> getClipboardText() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    return data?.text;
  }

  /// Get device locale
  static String getDeviceLocale(BuildContext context) {
    return Localizations.localeOf(context).toString();
  }

  /// Get device timezone
  static String getDeviceTimezone() {
    return DateTime.now().timeZoneName;
  }

  /// Check if device is charging
  static Future<bool> isDeviceCharging() async {
    // Note: This requires battery level plugin
    // For now, return true as placeholder
    return true;
  }

  /// Get battery level
  static Future<int> getBatteryLevel() async {
    // Note: This requires battery level plugin
    // For now, return 100 as placeholder
    return 100;
  }
}

/// Haptic feedback types
enum HapticFeedbackType {
  lightImpact,
  mediumImpact,
  heavyImpact,
  selectionClick,
  vibrate,
}
