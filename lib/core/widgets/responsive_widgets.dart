import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

/// Responsive container that adapts to different screen sizes
class ResponsiveContainer extends StatelessWidget {
  const ResponsiveContainer({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.maxWidth,
    this.centered = true,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? maxWidth;
  final bool centered;

  @override
  Widget build(BuildContext context) {
    Widget container = Container(
      width: double.infinity,
      constraints: BoxConstraints(
        maxWidth: maxWidth ?? _getMaxWidth(),
      ),
      padding: padding ?? _getDefaultPadding(),
      margin: margin,
      child: child,
    );

    if (centered) {
      return Center(child: container);
    }

    return container;
  }

  double _getMaxWidth() {
    if (SizerUtil.deviceType == DeviceType.mobile) {
      return double.infinity;
    } else if (SizerUtil.deviceType == DeviceType.tablet) {
      return 600;
    } else {
      return 800;
    }
  }

  EdgeInsetsGeometry _getDefaultPadding() {
    if (SizerUtil.deviceType == DeviceType.mobile) {
      return EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h);
    } else {
      return EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h);
    }
  }
}

/// Responsive grid that adapts column count based on screen size
class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    super.key,
    required this.children,
    this.spacing = 16,
    this.runSpacing = 16,
    this.mobileColumns = 1,
    this.tabletColumns = 2,
    this.desktopColumns = 3,
  });

  final List<Widget> children;
  final double spacing;
  final double runSpacing;
  final int mobileColumns;
  final int tabletColumns;
  final int desktopColumns;

  @override
  Widget build(BuildContext context) {
    final crossAxisCount = _getCrossAxisCount();
    
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: spacing,
        mainAxisSpacing: runSpacing,
        childAspectRatio: 1,
      ),
      itemCount: children.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) => children[index],
    );
  }

  int _getCrossAxisCount() {
    if (SizerUtil.deviceType == DeviceType.mobile) {
      return mobileColumns;
    } else if (SizerUtil.deviceType == DeviceType.tablet) {
      return tabletColumns;
    } else {
      return desktopColumns;
    }
  }
}

/// Responsive text that scales based on screen size
class ResponsiveText extends StatelessWidget {
  const ResponsiveText(
    this.text, {
    super.key,
    this.style,
    this.textAlign,
    this.overflow,
    this.maxLines,
    this.scaleFactor = 1.0,
  });

  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final int? maxLines;
  final double scaleFactor;

  @override
  Widget build(BuildContext context) {
    final baseStyle = style ?? Theme.of(context).textTheme.bodyMedium!;
    final fontSize = baseStyle.fontSize ?? 14;
    
    final responsiveFontSize = _getResponsiveFontSize(fontSize);
    
    return Text(
      text,
      style: baseStyle.copyWith(
        fontSize: responsiveFontSize * scaleFactor,
      ),
      textAlign: textAlign,
      overflow: overflow,
      maxLines: maxLines,
    );
  }

  double _getResponsiveFontSize(double baseFontSize) {
    if (SizerUtil.deviceType == DeviceType.mobile) {
      return baseFontSize;
    } else if (SizerUtil.deviceType == DeviceType.tablet) {
      return baseFontSize * 1.1;
    } else {
      return baseFontSize * 1.2;
    }
  }
}

/// Responsive spacing helper
class ResponsiveSpacing {
  /// Horizontal spacing based on screen width
  static double get horizontal {
    if (SizerUtil.deviceType == DeviceType.mobile) {
      return 4.w;
    } else if (SizerUtil.deviceType == DeviceType.tablet) {
      return 6.w;
    } else {
      return 8.w;
    }
  }

  /// Vertical spacing based on screen height
  static double get vertical {
    if (SizerUtil.deviceType == DeviceType.mobile) {
      return 2.h;
    } else if (SizerUtil.deviceType == DeviceType.tablet) {
      return 3.h;
    } else {
      return 4.h;
    }
  }

  /// Small spacing
  static double get small {
    return SizerUtil.deviceType == DeviceType.mobile ? 1.w : 2.w;
  }

  /// Medium spacing
  static double get medium {
    return SizerUtil.deviceType == DeviceType.mobile ? 2.w : 3.w;
  }

  /// Large spacing
  static double get large {
    return SizerUtil.deviceType == DeviceType.mobile ? 4.w : 6.w;
  }
}

/// Responsive padding helper
class ResponsivePadding {
  /// All sides padding
  static EdgeInsets get all => EdgeInsets.all(ResponsiveSpacing.medium);

  /// Horizontal padding
  static EdgeInsets get horizontal => EdgeInsets.symmetric(
    horizontal: ResponsiveSpacing.horizontal,
  );

  /// Vertical padding
  static EdgeInsets get vertical => EdgeInsets.symmetric(
    vertical: ResponsiveSpacing.vertical,
  );

  /// Symmetric padding
  static EdgeInsets symmetric({
    double? horizontal,
    double? vertical,
  }) => EdgeInsets.symmetric(
    horizontal: horizontal ?? ResponsiveSpacing.horizontal,
    vertical: vertical ?? ResponsiveSpacing.vertical,
  );

  /// Custom padding with responsive values
  static EdgeInsets custom({
    double? top,
    double? bottom,
    double? left,
    double? right,
  }) => EdgeInsets.only(
    top: top ?? ResponsiveSpacing.vertical,
    bottom: bottom ?? ResponsiveSpacing.vertical,
    left: left ?? ResponsiveSpacing.horizontal,
    right: right ?? ResponsiveSpacing.horizontal,
  );
}

/// Responsive breakpoints helper
class ResponsiveBreakpoints {
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 1024;

  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < mobileBreakpoint;
  }

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= mobileBreakpoint && width < tabletBreakpoint;
  }

  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= tabletBreakpoint;
  }
}

/// Responsive layout builder
class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= ResponsiveBreakpoints.tabletBreakpoint) {
          return desktop ?? tablet ?? mobile;
        } else if (constraints.maxWidth >= ResponsiveBreakpoints.mobileBreakpoint) {
          return tablet ?? mobile;
        } else {
          return mobile;
        }
      },
    );
  }
}

/// Responsive safe area wrapper
class ResponsiveSafeArea extends StatelessWidget {
  const ResponsiveSafeArea({
    super.key,
    required this.child,
    this.minimum = EdgeInsets.zero,
  });

  final Widget child;
  final EdgeInsets minimum;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      minimum: minimum,
      child: ResponsiveContainer(
        child: child,
      ),
    );
  }
}
