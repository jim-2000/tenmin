import 'package:flutter/material.dart';

import 'package:tenmin/core/theme/theme_context.dart';
import 'package:tenmin/features/notices/domain/entities/notice.dart';
import 'package:tenmin/features/notices/presentation/widgets/card/notice_category_icon.dart';
import 'package:tenmin/features/notices/presentation/widgets/card/notice_title_block.dart';
import 'package:tenmin/features/notices/presentation/widgets/card/notice_trailing.dart';

// Always-visible row of a card: icon, meta and title, then the New pill and chevron.
class NoticeHeaderRow extends StatelessWidget {
  const NoticeHeaderRow({
    super.key,
    required this.notice,
    required this.expanded,
    required this.faded,
  });

  final Notice notice;
  final bool expanded;
  final bool faded;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: context.dimension.md,
      children: [
        NoticeCategoryIcon(category: notice.category, faded: faded),
        Expanded(
          child: NoticeTitleBlock(notice: notice, faded: faded),
        ),
        NoticeTrailing(isUnread: !notice.isRead, expanded: expanded),
      ],
    );
  }
}
