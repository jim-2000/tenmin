import 'package:flutter/material.dart';

import 'package:tenmin/core/theme/theme_context.dart';
import 'package:tenmin/features/notices/domain/entities/notice.dart';
import 'package:tenmin/features/notices/presentation/widgets/card/notice_body_details.dart';
import 'package:tenmin/features/notices/presentation/widgets/card/notice_header_row.dart';

// Card inside: header row (faded once read and closed), plus the body that grows when opened.
class NoticeCardContent extends StatelessWidget {
  const NoticeCardContent({
    super.key,
    required this.notice,
    required this.expanded,
  });

  final Notice notice;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final dimension = context.dimension;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: dimension.lg + dimension.xs,
        vertical: dimension.lg,
      ),
      child: AnimatedSize(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        alignment: Alignment.topCenter,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NoticeHeaderRow(
              notice: notice,
              expanded: expanded,
              faded: notice.isRead && !expanded,
            ),
            if (expanded) NoticeBodyDetails(notice: notice),
          ],
        ),
      ),
    );
  }
}
