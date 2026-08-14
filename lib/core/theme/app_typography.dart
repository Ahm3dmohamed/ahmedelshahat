import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTypography {
  static TextStyle getDisplay({
    required bool isDark,
    required bool isArabic,
    double fontSize = 48,
    FontWeight fontWeight = FontWeight.w800,
    double height = 1.15,
  }) {
    final color = isDark ? const Color(0xFFF8FAFC) : const Color(0xFF0F172A);
    if (isArabic) {
      return GoogleFonts.cairo(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        height: height,
      );
    }
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: -1.0,
    );
  }

  static TextStyle getHeading({
    required bool isDark,
    required bool isArabic,
    double fontSize = 28,
    FontWeight fontWeight = FontWeight.w700,
    double height = 1.25,
  }) {
    final color = isDark ? const Color(0xFFF8FAFC) : const Color(0xFF0F172A);
    if (isArabic) {
      return GoogleFonts.cairo(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        height: height,
      );
    }
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: -0.5,
    );
  }

  static TextStyle getTitle({
    required bool isDark,
    required bool isArabic,
    double fontSize = 20,
    FontWeight fontWeight = FontWeight.w600,
    double height = 1.35,
  }) {
    final color = isDark ? const Color(0xFFF8FAFC) : const Color(0xFF0F172A);
    if (isArabic) {
      return GoogleFonts.cairo(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        height: height,
      );
    }
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
    );
  }

  static TextStyle getBody({
    required bool isDark,
    required bool isArabic,
    double fontSize = 16,
    FontWeight fontWeight = FontWeight.w400,
    double height = 1.6,
    bool isSecondary = false,
  }) {
    final color = isDark
        ? (isSecondary ? const Color(0xFF94A3B8) : const Color(0xFFCBD5E1))
        : (isSecondary ? const Color(0xFF64748B) : const Color(0xFF334155));

    if (isArabic) {
      return GoogleFonts.cairo(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        height: height,
      );
    }
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
    );
  }

  static TextStyle getCaption({
    required bool isDark,
    required bool isArabic,
    double fontSize = 13,
    FontWeight fontWeight = FontWeight.w500,
  }) {
    final color = isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8);
    if (isArabic) {
      return GoogleFonts.cairo(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
      );
    }
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: 0.2,
    );
  }

  static TextStyle getCode({
    required bool isDark,
    double fontSize = 14,
  }) {
    return GoogleFonts.firaCode(
      fontSize: fontSize,
      fontWeight: FontWeight.w500,
      color: isDark ? const Color(0xFF00F2FE) : const Color(0xFF2563EB),
    );
  }
}
