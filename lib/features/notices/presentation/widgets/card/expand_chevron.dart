import 'package:flutter/material.dart';

import 'package:tenmin/core/theme/theme_context.dart';

// Chevron that turns upside down while the card is open.
class ExpandChevron extends StatelessWidget {
  const ExpandChevron({super.key, required this.expanded});

  final bool expanded;

  @override
  Widget build(BuildContext context) {
    return AnimatedRotation(
      turns: expanded ? 0.5 : 0,
      duration: const Duration(milliseconds: 220),
      child: Icon(
        Icons.keyboard_arrow_down_rounded,
        size: context.dimension.icon,
        color: context.colors.onSurfaceVariant,
      ),
    );
  }
}
