import 'package:flutter/material.dart';

class Breakpoints {
  static const double mobileMax = 600.0;
  static const double tabletMax = 1024.0;
  static const double desktopMin = 1025.0;
  static const double maxContentWidth = 1280.0;
}

extension ResponsiveContext on BuildContext {
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  bool get isMobile => screenWidth < Breakpoints.mobileMax;
  bool get isTablet => screenWidth >= Breakpoints.mobileMax && screenWidth <= Breakpoints.tabletMax;
  bool get isDesktop => screenWidth > Breakpoints.tabletMax;
}
