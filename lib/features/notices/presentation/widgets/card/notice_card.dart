import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:tenmin/core/localization/app_string.dart';
import 'package:tenmin/core/theme/theme_context.dart';
import 'package:tenmin/features/notices/domain/entities/notice.dart';
import 'package:tenmin/features/notices/presentation/controllers/notice_view_providers.dart';
import 'package:tenmin/features/notices/presentation/controllers/notices_controller.dart';
import 'package:tenmin/features/notices/presentation/widgets/card/notice_card_content.dart';

// Tappable notice card: opens in place and marks the notice read straight away.
class NoticeCard extends ConsumerWidget {
  const NoticeCard({super.key, required this.notice});

  final Notice notice;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expanded = ref.watch(expandedNoticeProvider) == notice.id;
    final status = notice.isRead
        ? AppString.noticesRead
        : AppString.noticesUnread;

    return Semantics(
      button: true,
      expanded: expanded,
      label: status.tr(),
      child: Card(
        clipBehavior: Clip.antiAlias,
        color: _background(context),
        shape: _shape(context, expanded),
        child: InkWell(
          onTap: () => _open(ref),
          child: NoticeCardContent(notice: notice, expanded: expanded),
        ),
      ),
    );
  }

  // Unread cards get a faint primary tint so they stand out at a glance.
  Color _background(BuildContext context) {
    final colors = context.colors;
    if (notice.isRead) return colors.surfaceContainerLow;
    return Color.alphaBlend(
      colors.primary.withValues(alpha: 0.06),
      colors.surfaceContainerLow,
    );
  }

  // Unread or open cards get a primary border; closed read cards keep the neutral one.
  ShapeBorder _shape(BuildContext context, bool expanded) {
    final colors = context.colors;
    final highlighted = !notice.isRead || expanded;
    return RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(context.dimension.radiusLg),
      side: BorderSide(
        color: highlighted
            ? colors.primary.withValues(alpha: 0.4)
            : colors.outlineVariant,
      ),
    );
  }

  void _open(WidgetRef ref) {
    ref.read(expandedNoticeProvider.notifier).toggle(notice.id);
    ref.read(noticesControllerProvider.notifier).markRead(notice.id);
  }
}
