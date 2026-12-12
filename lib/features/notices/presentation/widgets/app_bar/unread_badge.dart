import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:tenmin/core/localization/app_string.dart';
import 'package:tenmin/core/theme/theme_context.dart';
import 'package:tenmin/features/notices/presentation/controllers/notice_view_providers.dart';

// Pill with the unread count next to the title; hidden when everything is read.
class UnreadBadge extends ConsumerWidget {
  const UnreadBadge({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(unreadCountProvider);
    if (count == 0) return const SizedBox.shrink();

    final number = NumberFormat.decimalPattern(context.locale.toLanguageTag());
    return Semantics(
      label: AppString.noticesUnreadBadge.tr(args: [number.format(count)]),
      excludeSemantics: true,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: context.dimension.sm,
          vertical: context.dimension.xxs,
        ),
        decoration: ShapeDecoration(
          color: context.colors.primary,
          shape: const StadiumBorder(),
        ),
        child: Text(
          number.format(count),
          style: context.text.labelMedium?.copyWith(
            color: context.colors.onPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
