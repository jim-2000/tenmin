import 'package:flutter/material.dart';

import 'package:tenmin/core/theme/theme_context.dart';
import 'package:tenmin/features/notices/presentation/widgets/card/expand_chevron.dart';
import 'package:tenmin/features/notices/presentation/widgets/card/new_tag.dart';

// Right side of a card: the New pill when unread, and a chevron that shows open or closed.
class NoticeTrailing extends StatelessWidget {
  const NoticeTrailing({
    super.key,
    required this.isUnread,
    required this.expanded,
  });

  final bool isUnread;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      spacing: context.dimension.sm,
      children: [
        if (isUnread) const NewTag(),
        ExpandChevron(expanded: expanded),
      ],
    );
  }
}
