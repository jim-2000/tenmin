import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:tenmin/features/notices/presentation/controllers/notices_controller.dart';
import 'package:tenmin/features/notices/presentation/widgets/list/notices_feed_view.dart';
import 'package:tenmin/features/notices/presentation/widgets/states/notices_error_view.dart';
import 'package:tenmin/features/notices/presentation/widgets/states/notices_skeleton.dart';

// Picks the state to show; once data exists it stays visible during refreshes and refresh errors.
class NoticesContent extends ConsumerWidget {
  const NoticesContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final feed = ref.watch(noticesControllerProvider);
    if (feed.hasValue) return const NoticesFeedView();
    if (feed.isLoading) return const NoticesSkeleton();
    return const NoticesErrorView();
  }
}
