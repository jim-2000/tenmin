import 'package:flutter/material.dart';

import 'package:tenmin/core/theme/theme_context.dart';

// Grey rounded placeholder block used to build skeleton layouts.
class SkeletonBox extends StatelessWidget {
  const SkeletonBox({super.key, required this.height, this.width});

  final double height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(context.dimension.radiusSm),
      ),
    );
  }
}
