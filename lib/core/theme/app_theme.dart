import 'package:flutter/material.dart';

import 'package:tenmin/core/theme/app_colors.dart';
import 'package:tenmin/core/theme/app_dimension.dart';

// Builds light and dark ThemeData from hand-tuned colour schemes (no auto-generated tones).
abstract final class AppTheme {
  static const AppDimension _dimension = AppDimension();

  static const ColorScheme _lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.primary,
    onPrimary: AppColors.white,
    primaryContainer: AppColors.primarySoft,
    onPrimaryContainer: AppColors.ink,
    secondary: AppColors.primary,
    onSecondary: AppColors.white,
    error: AppColors.danger,
    onError: AppColors.white,
    errorContainer: AppColors.lightDangerSoft,
    onErrorContainer: AppColors.lightOnDangerSoft,
    surface: AppColors.lightBackground,
    onSurface: AppColors.ink,
    onSurfaceVariant: AppColors.lightMuted,
    surfaceContainerLowest: AppColors.white,
    surfaceContainerLow: AppColors.lightCard,
    surfaceContainer: AppColors.lightContainer,
    surfaceContainerHigh: AppColors.lightContainerHigh,
    surfaceContainerHighest: AppColors.lightSkeleton,
    outline: AppColors.lightOutline,
    outlineVariant: AppColors.lightBorder,
    inverseSurface: AppColors.ink,
    onInverseSurface: AppColors.white,
    inversePrimary: AppColors.lightPrimaryOnInverse,
  );

  static const ColorScheme _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: AppColors.darkPrimary,
    onPrimary: AppColors.darkOnPrimary,
    primaryContainer: AppColors.darkPrimarySoft,
    onPrimaryContainer: AppColors.darkOnPrimarySoft,
    secondary: AppColors.darkPrimary,
    onSecondary: AppColors.darkOnPrimary,
    error: AppColors.darkDanger,
    onError: AppColors.darkOnDanger,
    errorContainer: AppColors.darkDangerSoft,
    onErrorContainer: AppColors.darkOnDangerSoft,
    surface: AppColors.darkBackground,
    onSurface: AppColors.darkText,
    onSurfaceVariant: AppColors.darkMuted,
    surfaceContainerLowest: AppColors.darkBackground,
    surfaceContainerLow: AppColors.darkCard,
    surfaceContainer: AppColors.darkContainer,
    surfaceContainerHigh: AppColors.darkContainerHigh,
    surfaceContainerHighest: AppColors.darkSkeleton,
    outline: AppColors.darkOutline,
    outlineVariant: AppColors.darkBorder,
    inverseSurface: AppColors.darkText,
    onInverseSurface: AppColors.ink,
    inversePrimary: AppColors.primary,
  );

  static ThemeData get light => _build(_lightScheme);

  static ThemeData get dark => _build(_darkScheme);

  static ThemeData _build(ColorScheme scheme) {
    final radiusMd = BorderRadius.circular(_dimension.radiusMd);
    final border = BorderSide(color: scheme.outlineVariant);

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      extensions: const [_dimension],
      dividerTheme: DividerThemeData(color: scheme.outlineVariant),
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: scheme.surfaceContainerLow,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: radiusMd, side: border),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: scheme.surfaceContainerLow,
        selectedColor: scheme.primary,
        side: border,
        shape: const StadiumBorder(),
      ),
      switchTheme: const SwitchThemeData(
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      listTileTheme: ListTileThemeData(
        iconColor: scheme.onSurfaceVariant,
        shape: RoundedRectangleBorder(borderRadius: radiusMd),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: TextStyle(color: scheme.onInverseSurface),
        actionTextColor: scheme.inversePrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_dimension.radiusSm),
        ),
      ),
    );
  }
}
