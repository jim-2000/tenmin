import 'package:flutter/material.dart';

import 'package:tenmin/core/theme/app_dimension.dart';

// Short theme accessors, e.g. context.dimension.md or context.colors.primary.
extension ThemeContext on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => theme.colorScheme;
  TextTheme get text => theme.textTheme;
  AppDimension get dimension => theme.extension<AppDimension>()!;
}
