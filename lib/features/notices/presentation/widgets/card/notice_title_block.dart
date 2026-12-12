import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:tenmin/core/theme/theme_context.dart';
import 'package:tenmin/features/notices/domain/entities/notice.dart';
import 'package:tenmin/features/notices/presentation/widgets/card/notice_meta_line.dart';

// "EXAMS · 2 h ago" meta line above the title (bold when unread, muted when faded).
class NoticeTitleBlock extends StatelessWidget {
  const NoticeTitleBlock({
    super.key,
    required this.notice,
    required this.faded,
  });

  final Notice notice;
  final bool faded;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: context.dimension.xs,
      children: [
        NoticeMetaLine(notice: notice, faded: faded),
        Text(
          notice.title.of(context.locale.languageCode),
          style: context.text.titleMedium?.copyWith(
            height: 1.3,
            fontWeight: notice.isRead ? FontWeight.w500 : FontWeight.w700,
            color: faded ? colors.onSurfaceVariant : colors.onSurface,
          ),
        ),
      ],
    );
  }
}
