import 'package:flutter/material.dart';

/// Breakpoints for TeamSync responsive layout.
///  Mobile  : width < 600
///  Tablet  : 600 <= width < 1024
///  Desktop : width >= 1024
class AppResponsive {
  final double _width;
  final double _height;

  AppResponsive._(BuildContext context)
      : _width = MediaQuery.of(context).size.width,
        _height = MediaQuery.of(context).size.height;

  factory AppResponsive.of(BuildContext context) => AppResponsive._(context);

  // -- Breakpoints -----------------------------------------------------------
  bool get isMobile => _width < 600;
  bool get isTablet => _width >= 600 && _width < 1024;
  bool get isDesktop => _width >= 1024;
  bool get isWide => _width >= 600;

  double get screenWidth => _width;
  double get screenHeight => _height;

  // -- Proportional sizing ---------------------------------------------------
  double w(double percent) => _width * percent / 100;
  double h(double percent) => _height * percent / 100;

  // -- Adaptive padding ------------------------------------------------------
  EdgeInsets get screenPadding {
    if (isDesktop) return const EdgeInsets.symmetric(horizontal: 48, vertical: 24);
    if (isTablet) return const EdgeInsets.symmetric(horizontal: 32, vertical: 20);
    return const EdgeInsets.symmetric(horizontal: 20, vertical: 16);
  }

  double get horizontalPadding {
    if (isDesktop) return 48;
    if (isTablet) return 32;
    return 20;
  }

  // -- Grid columns ----------------------------------------------------------
  int get gridColumns {
    if (isDesktop) return 3;
    if (isTablet) return 2;
    return 1;
  }

  int get statsColumns {
    if (isDesktop) return 6;
    if (isTablet) return 4;
    return 2;
  }

  int get quickActionColumns {
    if (isDesktop) return 8;
    if (isTablet) return 6;
    return 4;
  }

  // -- Font scale ------------------------------------------------------------
  double get fontScale {
    if (isDesktop) return 1.1;
    if (isTablet) return 1.05;
    return 1.0;
  }

  // -- Max content width -----------------------------------------------------
  double get maxContentWidth {
    if (isDesktop) return 1200;
    if (isTablet) return 900;
    return double.infinity;
  }

  Widget constrained(Widget child) {
    if (isMobile) return child;
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxContentWidth),
        child: child,
      ),
    );
  }

  double get formMaxWidth {
    if (isDesktop) return 480;
    if (isTablet) return 440;
    return double.infinity;
  }

  // -- Spacing helpers -------------------------------------------------------
  double get spacingXS => 4;
  double get spacingSM => 8;
  double get spacingMD => isMobile ? 16 : 20;
  double get spacingLG => isMobile ? 24 : 32;
  double get spacingXL => isMobile ? 32 : 48;

  // -- Nav rail width --------------------------------------------------------
  double get navRailWidth => isDesktop ? 72 : 0;

  // -- Static builder --------------------------------------------------------
  static Widget builder({
    required BuildContext context,
    required Widget mobile,
    Widget? tablet,
    Widget? desktop,
  }) {
    final r = AppResponsive.of(context);
    if (r.isDesktop && desktop != null) return desktop;
    if (r.isTablet && tablet != null) return tablet;
    return mobile;
  }
}

extension ResponsiveContext on BuildContext {
  AppResponsive get responsive => AppResponsive.of(this);
  bool get isMobile => AppResponsive.of(this).isMobile;
  bool get isTablet => AppResponsive.of(this).isTablet;
  bool get isDesktop => AppResponsive.of(this).isDesktop;
}
