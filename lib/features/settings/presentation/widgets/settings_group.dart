import 'package:flutter/material.dart';

import 'package:tenmin/core/theme/theme_context.dart';

// Bold section heading with its rows inside one rounded card, plus an optional footnote.
class SettingsGroup extends StatelessWidget {
  const SettingsGroup({
    super.key,
    required this.title,
    required this.children,
    this.footer,
  });

  final String title;
  final List<Widget> children;
  final String? footer;

  @override
  Widget build(BuildContext context) {
    final dimension = context.dimension;
    final footer = this.footer;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: dimension.sm,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: dimension.xs),
          child: Text(
            title,
            style: context.text.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Card(child: Column(children: children)),
        if (footer != null)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: dimension.xs),
            child: Text(
              footer,
              style: context.text.bodySmall?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
          ),
      ],
    );
  }
}
