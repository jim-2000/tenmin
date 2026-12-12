import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:tenmin/core/localization/app_string.dart';
import 'package:tenmin/features/notices/presentation/controllers/notice_view_providers.dart';
import 'package:tenmin/features/notices/presentation/controllers/notices_controller.dart';

// Marks every notice read; disabled when there is nothing unread, which also blocks double taps.
class MarkAllReadButton extends ConsumerWidget {
  const MarkAllReadButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasUnread = ref.watch(unreadCountProvider) > 0;
    return TextButton(
      onPressed: hasUnread
          ? ref.read(noticesControllerProvider.notifier).markAllRead
          : null,
      child: Text(AppString.noticesMarkAllRead.tr()),
    );
  }
}
