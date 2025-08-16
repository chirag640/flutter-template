import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// Platform detection and utility functions
class PlatformUtils {
  PlatformUtils._();

  /// Check if running on iOS
  static bool get isIOS => !kIsWeb && Platform.isIOS;

  /// Check if running on Android
  static bool get isAndroid => !kIsWeb && Platform.isAndroid;

  /// Check if running on Web
  static bool get isWeb => kIsWeb;

  /// Check if running on Desktop (Windows, macOS, Linux)
  static bool get isDesktop => !kIsWeb && (Platform.isWindows || Platform.isMacOS || Platform.isLinux);

  /// Check if running on Mobile (iOS or Android)
  static bool get isMobile => isIOS || isAndroid;

  /// Check if running on a tablet (based on screen size)
  static bool isTablet(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final diagonal = (size.width * size.width + size.height * size.height);
    return diagonal > 1100000; // Roughly 7+ inches
  }

  /// Get device type based on screen size
  static DeviceType getDeviceType(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;

    if (width < 600) {
      return DeviceType.mobile;
    } else if (width < 900) {
      return DeviceType.tablet;
    } else {
      return DeviceType.desktop;
    }
  }

  /// Get device orientation
  static bool isLandscape(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.landscape;
  }

  /// Get device orientation
  static bool isPortrait(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.portrait;
  }

  /// Get device information
  static Future<DeviceInfo> getDeviceInfo() async {
    final deviceInfo = DeviceInfoPlugin();
    final packageInfo = await PackageInfo.fromPlatform();

    if (isIOS) {
      final iosInfo = await deviceInfo.iosInfo;
      return DeviceInfo(
        platform: 'iOS',
        model: iosInfo.model,
        version: iosInfo.systemVersion,
        appVersion: packageInfo.version,
        buildNumber: packageInfo.buildNumber,
      );
    } else if (isAndroid) {
      final androidInfo = await deviceInfo.androidInfo;
      return DeviceInfo(
        platform: 'Android',
        model: androidInfo.model,
        version: androidInfo.version.release,
        appVersion: packageInfo.version,
        buildNumber: packageInfo.buildNumber,
      );
    } else if (isWeb) {
      final webInfo = await deviceInfo.webBrowserInfo;
      return DeviceInfo(
        platform: 'Web',
        model: webInfo.browserName.name,
        version: webInfo.appVersion ?? 'Unknown',
        appVersion: packageInfo.version,
        buildNumber: packageInfo.buildNumber,
      );
    } else {
      return DeviceInfo(
        platform: 'Unknown',
        model: 'Unknown',
        version: 'Unknown',
        appVersion: packageInfo.version,
        buildNumber: packageInfo.buildNumber,
      );
    }
  }

  /// Get safe area padding
  static EdgeInsets getSafeAreaPadding(BuildContext context) {
    return MediaQuery.of(context).padding;
  }

  /// Get status bar height
  static double getStatusBarHeight(BuildContext context) {
    return MediaQuery.of(context).padding.top;
  }

  /// Get bottom safe area height
  static double getBottomSafeArea(BuildContext context) {
    return MediaQuery.of(context).padding.bottom;
  }

  /// Check if device has a notch or punch hole
  static bool hasDisplayCutout(BuildContext context) {
    final padding = MediaQuery.of(context).padding;
    return padding.top > 24; // Standard status bar is usually 24dp
  }

  /// Get screen size category
  static ScreenSize getScreenSize(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final diagonal = size.shortestSide;

    if (diagonal < 600) {
      return ScreenSize.small;
    } else if (diagonal < 900) {
      return ScreenSize.medium;
    } else {
      return ScreenSize.large;
    }
  }

  /// Get appropriate text scale factor
  static double getTextScaleFactor(BuildContext context) {
    final textScaleFactor = MediaQuery.of(context).textScaleFactor;
    // Clamp between 0.8 and 1.3 for better UX
    return textScaleFactor.clamp(0.8, 1.3);
  }

  /// Check if dark mode is enabled system-wide
  static bool isSystemDarkMode(BuildContext context) {
    return MediaQuery.of(context).platformBrightness == Brightness.dark;
  }

  /// Get system navigation bar height
  static double getNavigationBarHeight(BuildContext context) {
    return MediaQuery.of(context).padding.bottom;
  }

  /// Check if high contrast is enabled
  static bool isHighContrast(BuildContext context) {
    return MediaQuery.of(context).highContrast;
  }

  /// Check if animations are disabled
  static bool areAnimationsDisabled(BuildContext context) {
    return MediaQuery.of(context).disableAnimations;
  }

  /// Get device pixel ratio
  static double getDevicePixelRatio(BuildContext context) {
    return MediaQuery.of(context).devicePixelRatio;
  }

  /// Convert dp to pixels
  static double dpToPx(BuildContext context, double dp) {
    return dp * getDevicePixelRatio(context);
  }

  /// Convert pixels to dp
  static double pxToDp(BuildContext context, double px) {
    return px / getDevicePixelRatio(context);
  }
}

/// Device type enumeration
enum DeviceType {
  mobile,
  tablet,
  desktop,
}

/// Screen size enumeration
enum ScreenSize {
  small,
  medium,
  large,
}

/// Device information model
class DeviceInfo {
  final String platform;
  final String model;
  final String version;
  final String appVersion;
  final String buildNumber;

  const DeviceInfo({
    required this.platform,
    required this.model,
    required this.version,
    required this.appVersion,
    required this.buildNumber,
  });

  @override
  String toString() {
    return 'DeviceInfo(platform: $platform, model: $model, version: $version, '
           'appVersion: $appVersion, buildNumber: $buildNumber)';
  }
}

/// Responsive breakpoints
class ResponsiveBreakpoints {
  ResponsiveBreakpoints._();

  static const double mobile = 600;
  static const double tablet = 900;
  static const double desktop = 1200;
  static const double largeDesktop = 1800;

  /// Check if screen width is mobile size
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < mobile;
  }

  /// Check if screen width is tablet size
  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= mobile && width < desktop;
  }

  /// Check if screen width is desktop size
  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= desktop;
  }

  /// Check if screen width is large desktop size
  static bool isLargeDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= largeDesktop;
  }
}
