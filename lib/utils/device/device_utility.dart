import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

/// Utility class for device-related information and operations.
///
/// Provides screen dimensions, orientation checks, keyboard handling,
/// and other device-specific utilities commonly used in the app.
class DeviceUtility {
  DeviceUtility._();

  /// Returns the screen height in logical pixels.
  static double screenHeight(BuildContext context) =>
      MediaQuery.of(context).size.height;

  /// Returns the screen width in logical pixels.
  static double screenWidth(BuildContext context) =>
      MediaQuery.of(context).size.width;

  /// Returns the status bar height (top safe area padding).
  static double statusBarHeight(BuildContext context) =>
      MediaQuery.of(context).padding.top;

  /// Returns the bottom navigation bar height (bottom safe area padding).
  static double bottomNavigationBarHeight(BuildContext context) =>
      MediaQuery.of(context).padding.bottom;

  /// Returns the app bar height (status bar + toolbar).
  static double appBarHeight(BuildContext context) =>
      kToolbarHeight + statusBarHeight(context);

  /// Returns the device pixel ratio.
  static double pixelRatio(BuildContext context) =>
      MediaQuery.of(context).devicePixelRatio;

  /// Returns the text scaling factor set by the user.
  static double textScaleFactor(BuildContext context) =>
      MediaQuery.textScalerOf(context).scale(1.0);

  /// Returns true if the device orientation is landscape.
  static bool isLandscape(BuildContext context) =>
      MediaQuery.of(context).orientation == Orientation.landscape;

  /// Returns true if the device orientation is portrait.
  static bool isPortrait(BuildContext context) =>
      MediaQuery.of(context).orientation == Orientation.portrait;

  /// Returns true if the device is a tablet (screen width >= 600dp).
  static bool isTablet(BuildContext context) => screenWidth(context) >= 600;

  /// Returns true if the device is a phone (screen width < 600dp).
  static bool isPhone(BuildContext context) => screenWidth(context) < 600;

  /// Returns true if the device is in dark mode.
  static bool isDarkMode(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  /// Hides the on-screen keyboard.
  static void hideKeyboard(BuildContext context) =>
      FocusScope.of(context).unfocus();

  /// Hides the keyboard globally (works from any context).
  static void hideKeyboardGlobal() =>
      SystemChannels.textInput.invokeMethod('TextInput.hide');

  /// Returns the safe area padding (left, top, right, bottom).
  static EdgeInsets safeAreaPadding(BuildContext context) =>
      MediaQuery.of(context).padding;

  /// Returns the view insets (keyboard + system UI).
  static EdgeInsets viewInsets(BuildContext context) =>
      MediaQuery.of(context).viewInsets;

  /// Returns true if the keyboard is visible.
  static bool isKeyboardVisible(BuildContext context) =>
      MediaQuery.of(context).viewInsets.bottom > 0;

  /// Returns the keyboard height if visible, otherwise 0.
  static double keyboardHeight(BuildContext context) =>
      MediaQuery.of(context).viewInsets.bottom;

  /// Vibrates the device briefly (haptic feedback).
  static void hapticFeedback() => HapticFeedback.lightImpact();

  /// Vibrates with a medium intensity.
  static void hapticFeedbackMedium() => HapticFeedback.mediumImpact();

  /// Vibrates with a heavy intensity.
  static void hapticFeedbackHeavy() => HapticFeedback.heavyImpact();

  /// Returns a responsive value based on the screen width.
  /// [mobile] is used for phone screens (< 600dp).
  /// [tablet] is used for tablet screens (>= 600dp).
  static T responsive<T>(BuildContext context, T mobile, T tablet) =>
      isTablet(context) ? tablet : mobile;

  /// Returns a size scaled proportionally to the screen width.
  /// Useful for responsive font sizes.
  static double scaleWidth(BuildContext context, double size) =>
      size * (screenWidth(context) / 375); // 375 is iPhone 11 width

  /// Returns a size scaled proportionally to the screen height.
  /// Useful for responsive spacing.
  static double scaleHeight(BuildContext context, double size) =>
      size * (screenHeight(context) / 812); // 812 is iPhone 11 height

  /// Returns the shortest side of the screen.
  static double shortestSide(BuildContext context) =>
      MediaQuery.of(context).size.shortestSide;

  /// Returns the longest side of the screen.
  static double longestSide(BuildContext context) =>
      MediaQuery.of(context).size.longestSide;

  /// Returns the device type as a readable string.
  static String deviceType(BuildContext context) =>
      isTablet(context) ? 'tablet' : 'phone';

  /// Is device having internet connection or not
  static Future<bool> isConnectedToInternet() async {
    // Implement your logic to check internet connectivity here.
    // You can use packages like 'connectivity_plus' or 'internet_connection_checker'.
    try {
      final result = await InternetAddress.lookup('example.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    }
  }

  static bool isIOS() => Platform.isIOS;
  static bool isAndroid() => Platform.isAndroid;
  static void launchURL(String url) async {
    // ignore: deprecated_member_use
    if (await canLaunch(url)) {
      // ignore: deprecated_member_use
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }
}
