import 'package:flutter/material.dart';

// Spacing, radius and size scale exposed as a theme extension so layouts never use magic numbers.
@immutable
class AppDimension extends ThemeExtension<AppDimension> {
  const AppDimension({
    this.xxs = 2,
    this.xs = 4,
    this.sm = 8,
    this.md = 12,
    this.lg = 16,
    this.xl = 24,
    this.xxl = 32,
    this.radiusSm = 8,
    this.radiusMd = 12,
    this.radiusLg = 16,
    this.iconBox = 44,
    this.icon = 22,
    this.stateCircle = 72,
    this.logo = 64,
  });

  final double xxs;
  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double xxl;
  final double radiusSm;
  final double radiusMd;
  final double radiusLg;
  final double iconBox;
  final double icon;
  final double stateCircle;
  final double logo;

  // Dimensions are the same in light and dark mode, so copy and lerp keep this instance.
  @override
  AppDimension copyWith() => this;

  @override
  AppDimension lerp(AppDimension? other, double t) => this;
}
