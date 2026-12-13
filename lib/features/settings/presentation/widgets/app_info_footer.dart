import 'package:flutter/material.dart';

import 'package:tenmin/core/theme/theme_context.dart';
import 'package:tenmin/env.dart';

// App name and description from Env at the bottom of the settings page.
class AppInfoFooter extends StatelessWidget {
  const AppInfoFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final muted = context.colors.onSurfaceVariant;
    return Column(
      spacing: context.dimension.xxs,
      children: [
        Text(
          Env.appName,
          style: context.text.labelLarge?.copyWith(color: muted),
        ),
        Text(
          Env.appDescription,
          textAlign: TextAlign.center,
          style: context.text.bodySmall?.copyWith(color: muted),
        ),
      ],
    );
  }
}
