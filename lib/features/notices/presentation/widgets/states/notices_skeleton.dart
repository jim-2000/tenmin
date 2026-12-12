import 'package:flutter/material.dart';

import 'package:tenmin/core/theme/theme_context.dart';
import 'package:tenmin/core/widgets/skeleton_pulse.dart';
import 'package:tenmin/features/notices/presentation/widgets/states/notice_skeleton_tile.dart';

// Loading state: a pulsing column of card-shaped placeholders.
class NoticesSkeleton extends StatelessWidget {
  const NoticesSkeleton({super.key});

  static const int _count = 6;

  @override
  Widget build(BuildContext context) {
    final dimension = context.dimension;
    return SkeletonPulse(
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.all(dimension.lg),
        itemCount: _count,
        separatorBuilder: (_, _) => SizedBox(height: dimension.lg),
        itemBuilder: (_, _) => const NoticeSkeletonTile(),
      ),
    );
  }
}
