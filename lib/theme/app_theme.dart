import 'package:flutter/material.dart';

class AppTheme {
  // Colour Palette (from Section 5.2 of PDF)
  static const Color warmIvory = Color(0xFFF7F4ED);     // Main background
  static const Color deepViolet = Color(0xFF8275D5);    // Primary actions & emphasis
  static const Color softMint = Color(0xFFC6E3D4);      // Online indicators & accents
  static const Color onlineGreen = Color(0xFF2E8B57);   // Text/dot inside mint badge
  static const Color charcoal = Color(0xFF272633);      // Main text
  static const Color lavenderMist = Color(0xFFEAE5FA);  // Secondary surfaces
  static const Color mutedGrey = Color(0xFF92919B);     // Supporting text
  static const Color cardWhite = Colors.white;

  // Soft shadow used on cards, search bar, and bottom nav
  static List<BoxShadow> softShadow = [
    const BoxShadow(
      color: Color(0x12272633), // Subtle charcoal shadow
      blurRadius: 12,
      offset: Offset(0, 4),
    ),
  ];

  // Typography Styles (from Section 5.3 of PDF)
  static const TextStyle mainHeading = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.bold,
    color: charcoal,
  );

  static const TextStyle sectionHeading = TextStyle(
    fontSize: 19,
    fontWeight: FontWeight.w600,
    color: charcoal,
  );

  static const TextStyle contactName = TextStyle(
    fontSize: 15.5,
    fontWeight: FontWeight.w600,
    color: charcoal,
  );

  static const TextStyle messageBody = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.normal,
    color: mutedGrey,
  );

  static const TextStyle timestamp = TextStyle(
    fontSize: 11.5,
    fontWeight: FontWeight.w500,
    color: mutedGrey,
  );

  static const TextStyle supportingText = TextStyle(
    fontSize: 12.5,
    fontWeight: FontWeight.w500,
    color: mutedGrey,
  );
}