import 'package:flutter/material.dart';

import 'package:tenmin/core/theme/theme_context.dart';
import 'package:tenmin/core/widgets/state_view_icon.dart';

// Centered icon, title, message and optional action; shared by empty and error states.
class StateView extends StatelessWidget {
  const StateView({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
    required this.title,
    required this.message,
    this.action,
  });

  final IconData icon;
  final Color iconColor;
  final Color iconBackground;
  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final dimension = context.dimension;
    return Padding(
      padding: EdgeInsets.all(dimension.xl),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: dimension.sm,
        children: [
          StateViewIcon(
            icon: icon,
            color: iconColor,
            background: iconBackground,
          ),
          SizedBox(height: dimension.xs),
          Text(
            title,
            textAlign: TextAlign.center,
            style: context.text.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            message,
            textAlign: TextAlign.center,
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
          ?action,
        ],
      ),
    );
  }
}
