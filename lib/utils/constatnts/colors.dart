import 'dart:ui';

import 'package:flutter/material.dart';

class TColors {
  TColors._(); // prevent instantiation

  // =========================================================
  // PRIMARY BRAND COLORS (TRUST & SECURITY)
  // =========================================================
  static const Color primary = Color(0xFF1A237E);
  static const Color primaryLight = Color(0xFF2563EB);
  static const Color primaryDark = Color(0xFF172554);

  // =========================================================
  // SECONDARY & ACCENT COLORS
  // =========================================================
  static const Color secondary = Color(0xFF0D9488);
  static const Color secondaryLight = Color(0xFF14B8A6);
  static const Color accent = Color(0xFFF59E0B);

  // =========================================================
  // SEMANTIC / STATUS COLORS
  // =========================================================
  static const Color success = Color(0xFF2E7D32);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFD32F2F);
  static const Color info = Color(0xFF2563EB);

  // =========================================================
  // TEXT COLORS
  // =========================================================
  static const Color textPrimary = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF4B5563);
  static const Color textTertiary = Color(0xFF9CA3AF);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // =========================================================
  // LIGHT THEME SURFACES
  // =========================================================
  static const Color background = Color(0xFFF8F9FB); // MAIN APP BACKGROUND
  static const Color surface = Color(0xFFFFFFFF); // Cards, containers, modals

  static const Color inputLight = Color(0xFFF9FAFB);
  static const Color borderLight = Color(0xFFE5E7EB);
  static const Color dividerLight = Color(0xFFE5E7EB);

  // =========================================================
  // DARK THEME SURFACES (FINTECH STYLE)
  // =========================================================
  static const Color darkBackground = Color(
    0xFF0B1220,
  ); // MAIN DARK APP BACKGROUND
  static const Color darkSurface = Color(0xFF111827); // Cards, containers

  static const Color inputDark = Color(0xFF1F2933);
  static const Color borderDark = Color(0xFF374151);
  static const Color dividerDark = Color(0xFF374151);

  // =========================================================
  // ICON COLORS
  // =========================================================
  static const Color iconLight = Color(0xFF6B7280);
  static const Color iconDark = Color(0xFFD1D5DB);

  // =========================================================
  // OVERLAYS
  // =========================================================
  static const Color overlayDark = Color(0x99000000);
  static const Color overlayLight = Color(0x33000000);

  // =========================================================
  // GRADIENTS (USE SPARINGLY)
  // =========================================================
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient successGradient = LinearGradient(
    colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // =========================================================
  // SHADOWS (SOFT – FINTECH STYLE)
  // =========================================================
  static final List<BoxShadow> lightShadow = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.06),
      blurRadius: 6,
      offset: const Offset(0, 3),
    ),
  ];

  static final List<BoxShadow> darkShadow = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.4),
      blurRadius: 10,
      offset: const Offset(0, 5),
    ),
  ];
}
