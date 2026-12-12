import 'package:flutter/material.dart';

// Brand palette from the brief plus tuned light and dark tones; widgets read them via ColorScheme.
abstract final class AppColors {
  static const Color primary = Color(0xFF0891B2);
  static const Color primarySoft = Color(0xFFE6F6FA);
  static const Color ink = Color(0xFF0F2530);
  static const Color danger = Color(0xFFE5484D);
  static const Color white = Color(0xFFFFFFFF);

  static const Color lightBackground = Color(0xFFF5F8FA);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightContainer = Color(0xFFEEF3F5);
  static const Color lightContainerHigh = Color(0xFFE6EDF0);
  static const Color lightSkeleton = Color(0xFFDFE6EA);
  static const Color lightMuted = Color(0xFF5B6B73);
  static const Color lightOutline = Color(0xFF8A9AA2);
  static const Color lightBorder = Color(0xFFDDE5E9);
  static const Color lightDangerSoft = Color(0xFFFCE5E5);
  static const Color lightOnDangerSoft = Color(0xFF7A1518);
  static const Color lightPrimaryOnInverse = Color(0xFF67D3EC);

  static const Color darkPrimary = Color(0xFF38C3E2);
  static const Color darkOnPrimary = Color(0xFF032631);
  static const Color darkPrimarySoft = Color(0xFF103C49);
  static const Color darkOnPrimarySoft = Color(0xFFC4EDF7);
  static const Color darkBackground = Color(0xFF0B161B);
  static const Color darkCard = Color(0xFF122128);
  static const Color darkContainer = Color(0xFF172A32);
  static const Color darkContainerHigh = Color(0xFF1C323C);
  static const Color darkSkeleton = Color(0xFF223B46);
  static const Color darkText = Color(0xFFE4EDF0);
  static const Color darkMuted = Color(0xFF94AAB3);
  static const Color darkOutline = Color(0xFF557079);
  static const Color darkBorder = Color(0xFF213844);
  static const Color darkDanger = Color(0xFFFF7477);
  static const Color darkOnDanger = Color(0xFF3B0A0C);
  static const Color darkDangerSoft = Color(0xFF3E1D20);
  static const Color darkOnDangerSoft = Color(0xFFFFD9DA);
}
