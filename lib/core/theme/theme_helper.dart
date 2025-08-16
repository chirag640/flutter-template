import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'app_colors.dart';

/// Helper class for theme-related utilities
class ThemeHelper {
  ThemeHelper._();

  /// Check if the current theme is dark
  static bool isDark(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  /// Get theme-aware color
  static Color getColor(BuildContext context, {
    required Color lightColor,
    required Color darkColor,
  }) {
    return isDark(context) ? darkColor : lightColor;
  }

  /// Get adaptive text color based on background
  static Color getAdaptiveTextColor(Color backgroundColor) {
    // Calculate luminance to determine if background is light or dark
    final luminance = backgroundColor.computeLuminance();
    return luminance > 0.5 ? AppColors.lightText : AppColors.darkText;
  }

  /// Get contrast color for better readability
  static Color getContrastColor(Color color) {
    final luminance = color.computeLuminance();
    return luminance > 0.5 ? AppColors.black : AppColors.white;
  }
}

/// Responsive spacing utilities
class ResponsiveSpacing {
  ResponsiveSpacing._();

  // Base spacing values
  static double get tiny => 0.5.h;      // ~4px
  static double get small => 1.h;       // ~8px
  static double get medium => 2.h;      // ~16px
  static double get large => 3.h;       // ~24px
  static double get extraLarge => 4.h;  // ~32px
  static double get huge => 6.h;        // ~48px

  // Horizontal spacing
  static double get tinyH => 1.w;       // ~4px
  static double get smallH => 2.w;      // ~8px
  static double get mediumH => 4.w;     // ~16px
  static double get largeH => 6.w;      // ~24px
  static double get extraLargeH => 8.w; // ~32px
  static double get hugeH => 12.w;      // ~48px

  // Screen-based spacing
  static double screenPadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) return 4.w;  // Mobile
    if (width < 900) return 6.w;  // Tablet
    return 8.w;                   // Desktop
  }

  static double cardPadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) return 3.w;  // Mobile
    if (width < 900) return 4.w;  // Tablet
    return 5.w;                   // Desktop
  }

  // Common spacing widgets
  static Widget get verticalTiny => SizedBox(height: tiny);
  static Widget get verticalSmall => SizedBox(height: small);
  static Widget get verticalMedium => SizedBox(height: medium);
  static Widget get verticalLarge => SizedBox(height: large);
  static Widget get verticalExtraLarge => SizedBox(height: extraLarge);
  static Widget get verticalHuge => SizedBox(height: huge);

  static Widget get horizontalTiny => SizedBox(width: tinyH);
  static Widget get horizontalSmall => SizedBox(width: smallH);
  static Widget get horizontalMedium => SizedBox(width: mediumH);
  static Widget get horizontalLarge => SizedBox(width: largeH);
  static Widget get horizontalExtraLarge => SizedBox(width: extraLargeH);
  static Widget get horizontalHuge => SizedBox(width: hugeH);
}

/// Responsive size utilities
class ResponsiveSizes {
  ResponsiveSizes._();

  // Icon sizes
  static double get iconSmall => 4.w;   // ~16px
  static double get iconMedium => 6.w;  // ~24px
  static double get iconLarge => 8.w;   // ~32px
  static double get iconHuge => 12.w;   // ~48px

  // Button heights
  static double get buttonSmall => 5.h;   // ~40px
  static double get buttonMedium => 6.h;  // ~48px
  static double get buttonLarge => 7.h;   // ~56px

  // Card dimensions
  static double cardHeight(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    if (height < 600) return 20.h;  // Small screen
    if (height < 900) return 25.h;  // Medium screen
    return 30.h;                    // Large screen
  }

  static double cardWidth(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) return 90.w;   // Mobile: almost full width
    if (width < 900) return 80.w;   // Tablet: slightly narrower
    return 70.w;                    // Desktop: much narrower
  }

  // App bar height
  static double appBarHeight(BuildContext context) {
    return MediaQuery.of(context).size.height * 0.08;
  }

  // Bottom navigation height
  static double bottomNavHeight(BuildContext context) {
    return MediaQuery.of(context).size.height * 0.1;
  }
}

/// Responsive border radius utilities
class ResponsiveBorderRadius {
  ResponsiveBorderRadius._();

  static double get small => 1.w;    // ~4px
  static double get medium => 2.w;   // ~8px
  static double get large => 3.w;    // ~12px
  static double get extraLarge => 4.w; // ~16px

  // Common border radius
  static BorderRadius get smallRadius => BorderRadius.circular(small);
  static BorderRadius get mediumRadius => BorderRadius.circular(medium);
  static BorderRadius get largeRadius => BorderRadius.circular(large);
  static BorderRadius get extraLargeRadius => BorderRadius.circular(extraLarge);

  // Specific use cases
  static BorderRadius get buttonRadius => BorderRadius.circular(3.w);
  static BorderRadius get cardRadius => BorderRadius.circular(4.w);
  static BorderRadius get dialogRadius => BorderRadius.circular(5.w);
}

/// Animation duration constants
class AnimationDurations {
  AnimationDurations._();

  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
  static const Duration extraSlow = Duration(milliseconds: 800);
}

/// Animation curves
class AnimationCurves {
  AnimationCurves._();

  static const Curve easeIn = Curves.easeIn;
  static const Curve easeOut = Curves.easeOut;
  static const Curve easeInOut = Curves.easeInOut;
  static const Curve bounceIn = Curves.bounceIn;
  static const Curve bounceOut = Curves.bounceOut;
  static const Curve elasticIn = Curves.elasticIn;
  static const Curve elasticOut = Curves.elasticOut;
}

/// Elevation constants
class Elevations {
  Elevations._();

  static const double none = 0;
  static const double low = 2;
  static const double medium = 4;
  static const double high = 8;
  static const double extraHigh = 16;
}

/// Opacity constants
class Opacities {
  Opacities._();

  static const double transparent = 0.0;
  static const double veryLight = 0.1;
  static const double light = 0.3;
  static const double medium = 0.5;
  static const double heavy = 0.7;
  static const double veryHeavy = 0.9;
  static const double opaque = 1.0;
}
