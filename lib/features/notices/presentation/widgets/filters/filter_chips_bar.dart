import 'package:flutter/material.dart';

import 'package:tenmin/core/theme/theme_context.dart';
import 'package:tenmin/features/notices/presentation/controllers/notice_filter.dart';
import 'package:tenmin/features/notices/presentation/widgets/filters/filter_chip_item.dart';

// Wrapping row of All / Unread / category chips under the app bar.
class FilterChipsBar extends StatelessWidget {
  const FilterChipsBar({super.key});

  @override
  Widget build(BuildContext context) {
    final dimension = context.dimension;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        dimension.lg,
        dimension.xs,
        dimension.lg,
        dimension.md,
      ),
      child: Wrap(
        spacing: dimension.sm,
        runSpacing: dimension.sm,
        children: [
          for (final filter in NoticeFilter.values)
            FilterChipItem(filter: filter),
        ],
      ),
    );
  }
}
