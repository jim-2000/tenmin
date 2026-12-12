import 'package:flutter/material.dart';

import 'package:tenmin/core/theme/theme_context.dart';
import 'package:tenmin/features/notices/domain/entities/notice_category.dart';
import 'package:tenmin/features/notices/presentation/utils/notice_category_ui.dart';

// Rounded tile with the category icon; neutral when faded (read and closed).
class NoticeCategoryIcon extends StatelessWidget {
  const NoticeCategoryIcon({
    super.key,
    required this.category,
    required this.faded,
  });

  final NoticeCategory category;
  final bool faded;

  @override
  Widget build(BuildContext context) {
    final dimension = context.dimension;
    final colors = context.colors;
    return Container(
      width: dimension.iconBox,
      height: dimension.iconBox,
      decoration: BoxDecoration(
        color: faded ? colors.surfaceContainer : colors.primaryContainer,
        borderRadius: BorderRadius.circular(dimension.radiusMd),
      ),
      child: Icon(
        category.icon,
        size: dimension.icon,
        color: faded ? colors.onSurfaceVariant : colors.primary,
      ),
    );
  }
}
