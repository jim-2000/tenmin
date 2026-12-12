import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:tenmin/core/theme/theme_context.dart';
import 'package:tenmin/features/notices/domain/entities/notice.dart';
import 'package:tenmin/features/notices/presentation/widgets/card/attachment_tile.dart';

// Full notice text shown when the card is opened in place.
class NoticeBodyDetails extends StatelessWidget {
  const NoticeBodyDetails({super.key, required this.notice});

  final Notice notice;

  @override
  Widget build(BuildContext context) {
    final dimension = context.dimension;
    final link = notice.link;
    return Padding(
      padding: EdgeInsets.only(top: dimension.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: dimension.md,
        children: [
          const Divider(height: 1),
          Text(
            notice.body.of(context.locale.languageCode),
            style: context.text.bodyMedium?.copyWith(
              height: 1.55,
              color: context.colors.onSurface,
            ),
          ),
          if (link != null) AttachmentTile(link: link),
        ],
      ),
    );
  }
}
