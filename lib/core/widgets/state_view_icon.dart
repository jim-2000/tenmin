import 'package:flutter/material.dart';

import 'package:tenmin/core/theme/theme_context.dart';

// Soft circle with an icon at the top of a state view.
class StateViewIcon extends StatelessWidget {
  const StateViewIcon({
    super.key,
    required this.icon,
    required this.color,
    required this.background,
  });

  final IconData icon;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) {
    final size = context.dimension.stateCircle;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: background, shape: BoxShape.circle),
      child: Icon(icon, color: color, size: size / 2),
    );
  }
}
