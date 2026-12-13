import 'package:flutter/material.dart';

import 'package:tenmin/core/theme/theme_context.dart';
import 'package:tenmin/features/settings/presentation/widgets/settings_leading_icon.dart';

// One settings row: round icon, title, and a trailing value, chevron or switch.
class SettingsTile extends StatelessWidget {
  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    required this.trailing,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final Widget trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final dimension = context.dimension;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: dimension.lg,
          vertical: dimension.md,
        ),
        child: Row(
          spacing: dimension.md,
          children: [
            SettingsLeadingIcon(icon: icon),
            Expanded(child: Text(title, style: context.text.bodyLarge)),
            trailing,
          ],
        ),
      ),
    );
  }
}
