import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:tenmin/core/localization/app_string.dart';
import 'package:tenmin/core/theme/theme_context.dart';
import 'package:tenmin/core/widgets/state_view.dart';
import 'package:tenmin/features/notices/presentation/controllers/notice_filter.dart';
import 'package:tenmin/features/notices/presentation/controllers/notice_view_providers.dart';

// Empty state; the Unread filter shows a friendly "all caught up" message instead.
class NoticesEmptyView extends ConsumerWidget {
  const NoticesEmptyView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(selectedFilterProvider);
    final (icon, title, message) = switch (filter) {
      NoticeFilter.all => (
        Icons.campaign_outlined,
        AppString.emptyTitle,
        AppString.emptySubtitle,
      ),
      NoticeFilter.unread => (
        Icons.done_all,
        AppString.emptyCaughtUpTitle,
        AppString.emptyCaughtUpSubtitle,
      ),
      _ => (
        Icons.inbox_outlined,
        AppString.emptyCategoryTitle,
        AppString.emptyCategorySubtitle,
      ),
    };

    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: StateView(
            icon: icon,
            iconColor: context.colors.primary,
            iconBackground: context.colors.primaryContainer,
            title: title.tr(),
            message: message.tr(),
          ),
        ),
      ],
    );
  }
}
