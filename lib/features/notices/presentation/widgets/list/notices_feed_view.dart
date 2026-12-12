import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:tenmin/features/notices/presentation/controllers/notice_view_providers.dart';
import 'package:tenmin/features/notices/presentation/controllers/notices_controller.dart';
import 'package:tenmin/features/notices/presentation/widgets/list/notices_list.dart';
import 'package:tenmin/features/notices/presentation/widgets/states/notices_empty_view.dart';

// Loaded state: filtered list or empty view, both with pull to refresh.
class NoticesFeedView extends ConsumerWidget {
  const NoticesFeedView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notices = ref.watch(visibleNoticesProvider);
    return RefreshIndicator(
      onRefresh: ref.read(noticesControllerProvider.notifier).refresh,
      child: notices.isEmpty
          ? const NoticesEmptyView()
          : NoticesList(notices: notices),
    );
  }
}
