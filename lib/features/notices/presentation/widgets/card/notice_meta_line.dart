import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:tenmin/core/localization/relative_time.dart';
import 'package:tenmin/core/theme/theme_context.dart';
import 'package:tenmin/features/notices/domain/entities/notice.dart';
import 'package:tenmin/features/notices/presentation/controllers/notice_view_providers.dart';
import 'package:tenmin/features/notices/presentation/utils/notice_category_ui.dart';

// Small category label in caps followed by the relative publish time.
class NoticeMetaLine extends ConsumerWidget {
  const NoticeMetaLine({super.key, required this.notice, required this.faded});

  final Notice notice;
  final bool faded;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final time = relativeTime(
      notice.publishedAt,
      ref.watch(serverTimeProvider),
      context.locale,
    );
    final category = notice.category.labelKey.tr().toUpperCase();

    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: category,
            style: TextStyle(
              color: faded ? colors.onSurfaceVariant : colors.primary,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.6,
            ),
          ),
          TextSpan(text: '  ·  $time'),
        ],
      ),
      style: context.text.labelSmall?.copyWith(color: colors.onSurfaceVariant),
    );
  }
}
