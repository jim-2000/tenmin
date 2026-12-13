import 'package:flutter/material.dart';

import 'package:tenmin/core/localization/app_string.dart';

// Label key per theme mode for the Appearance row and its picker.
extension ThemeModeUi on ThemeMode {
  String get labelKey => switch (this) {
    ThemeMode.system => AppString.settingsThemeSystem,
    ThemeMode.light => AppString.settingsThemeLight,
    ThemeMode.dark => AppString.settingsThemeDark,
  };
}
