import 'package:flutter/material.dart';

import 'package:tenmin/core/theme/theme_context.dart';

// Soft round badge holding a settings row icon.
class SettingsLeadingIcon extends StatelessWidget {
  const SettingsLeadingIcon({super.key, required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final size = context.dimension.xxl + context.dimension.xs;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: context.colors.surfaceContainer,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 18, color: context.colors.onSurface),
    );
  }
}
