import 'package:flutter/material.dart';

import 'package:tenmin/core/theme/theme_context.dart';
import 'package:tenmin/core/widgets/skeleton_box.dart';

// Placeholder shaped like a notice card: icon square plus two text lines.
class NoticeSkeletonTile extends StatelessWidget {
  const NoticeSkeletonTile({super.key});

  @override
  Widget build(BuildContext context) {
    final dimension = context.dimension;
    return Row(
      spacing: dimension.md,
      children: [
        SkeletonBox(height: dimension.iconBox, width: dimension.iconBox),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: dimension.sm,
            children: [
              SkeletonBox(height: dimension.md),
              SkeletonBox(height: dimension.md, width: dimension.xxl * 3),
            ],
          ),
        ),
      ],
    );
  }
}
