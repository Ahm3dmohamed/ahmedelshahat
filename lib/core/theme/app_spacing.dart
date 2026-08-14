import 'package:flutter/material.dart';

class AppSpacing {
  static const double xxxs = 4.0;
  static const double xxs = 8.0;
  static const double xs = 12.0;
  static const double sm = 16.0;
  static const double md = 24.0;
  static const double lg = 32.0;
  static const double xl = 48.0;
  static const double xxl = 64.0;
  static const double xxxl = 96.0;
  static const double huge = 120.0;

  // Horizontal padding scale
  static const double mobilePadding = 16.0;
  static const double tabletPadding = 32.0;
  static const double desktopPadding = 64.0;

  // Max Container Width for Controlled Layout
  static const double maxContentWidth = 1280.0;

  // Radius Constants
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 24.0;
  static const double radiusFull = 999.0;

  // SizedBox Helpers
  static const SizedBox vGap4 = SizedBox(height: xxxs);
  static const SizedBox vGap8 = SizedBox(height: xxs);
  static const SizedBox vGap12 = SizedBox(height: xs);
  static const SizedBox vGap16 = SizedBox(height: sm);
  static const SizedBox vGap24 = SizedBox(height: md);
  static const SizedBox vGap32 = SizedBox(height: lg);
  static const SizedBox vGap48 = SizedBox(height: xl);
  static const SizedBox vGap64 = SizedBox(height: xxl);
  static const SizedBox vGap96 = SizedBox(height: xxxl);

  static const SizedBox hGap4 = SizedBox(width: xxxs);
  static const SizedBox hGap8 = SizedBox(width: xxs);
  static const SizedBox hGap12 = SizedBox(width: xs);
  static const SizedBox hGap16 = SizedBox(width: sm);
  static const SizedBox hGap24 = SizedBox(width: md);
  static const SizedBox hGap32 = SizedBox(width: lg);
  static const SizedBox hGap48 = SizedBox(width: xl);
}
