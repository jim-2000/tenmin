import 'package:flutter/material.dart';

import 'package:tenmin/core/theme/theme_context.dart';

// Trailing current value followed by a chevron, for rows that open a picker.
class SettingsValue extends StatelessWidget {
  const SettingsValue({super.key, required this.value});

  final String value;

  @override
  Widget build(BuildContext context) {
    final muted = context.colors.onSurfaceVariant;
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: context.dimension.xs,
      children: [
        Text(value, style: context.text.bodyMedium?.copyWith(color: muted)),
        Icon(Icons.chevron_right_rounded, color: muted),
      ],
    );
  }
}
