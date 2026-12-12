import 'package:flutter/material.dart';

import 'package:tenmin/core/theme/theme_context.dart';
import 'package:tenmin/features/notices/domain/entities/notice.dart';
import 'package:tenmin/features/notices/presentation/widgets/card/notice_card.dart';

// Scrollable list of notice cards; always scrollable so pull to refresh works with few items.
class NoticesList extends StatelessWidget {
  const NoticesList({super.key, required this.notices});

  final List<Notice> notices;

  @override
  Widget build(BuildContext context) {
    final dimension = context.dimension;
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        dimension.lg,
        0,
        dimension.lg,
        dimension.xxl,
      ),
      itemCount: notices.length,
      separatorBuilder: (_, _) => SizedBox(height: dimension.md),
      itemBuilder: (_, index) =>
          NoticeCard(key: ValueKey(notices[index].id), notice: notices[index]),
    );
  }
}
