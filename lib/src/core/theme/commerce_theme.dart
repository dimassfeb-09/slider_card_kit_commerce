import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Central theme configuration for the Commerce library.
class CommerceTheme {
  // --- Colors ---
  static const Color primary = Color(0xFF2A14B4);
  static const Color primaryContainer = Color(0xFF4338CA);
  static const Color background = Color(0xFFF7F9FB);
  static const Color onBackground = Color(0xFF191C1E);
  static const Color onSurface = Color(0xFF191C1E);
  static const Color onSurfaceVariant = Color(0xFF464554);
  static const Color outline = Color(0xFF777586);
  static const Color discountBadge = Color(
    0xFF8F3400,
  ); // tertiary container in HTML context
  static const Color ratingStar = Color(0xFFF59E0B);
  static const Color surfaceLowest = Colors.white;

  // --- Typography ---
  static TextStyle get headline => GoogleFonts.inter(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: onSurface,
  );

  static TextStyle get bodyLarge => GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: onSurface,
  );

  static TextStyle get bodyMedium => GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: onSurfaceVariant,
  );

  static TextStyle get labelSmall => GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.bold,
    letterSpacing: 1.2,
    color: primary,
  );

  // --- Shadows ---
  static List<BoxShadow> get cardShadow => [
    BoxShadow(
      color: const Color(0xFF191C1E).withOpacity(0.08),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];

  // --- Border Radii ---
  static const double radiusLg = 16.0;
  static const double radiusDefault = 8.0;

  static BorderRadius get cardRadius => BorderRadius.circular(radiusLg);
  static BorderRadius get buttonRadius => BorderRadius.circular(radiusDefault);
}
