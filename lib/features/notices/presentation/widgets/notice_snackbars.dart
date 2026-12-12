import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:tenmin/core/localization/app_string.dart';
import 'package:tenmin/features/notices/presentation/controllers/notice_view_providers.dart';
import 'package:tenmin/features/notices/presentation/controllers/notices_controller.dart';
import 'package:tenmin/features/notices/presentation/controllers/save_failure.dart';

// Shows a kind "couldn't save" snackbar whose Retry repeats the failed action.
void showSaveFailureSnackBar(
  BuildContext context,
  WidgetRef ref,
  SaveFailure failure,
) {
  final controller = ref.read(noticesControllerProvider.notifier);
  final expanded = ref.read(expandedNoticeProvider.notifier);

  final (messageKey, retry) = switch (failure) {
    MarkReadFailure(:final noticeId) => (
      AppString.snackbarMarkReadFailed,
      () {
        expanded.open(noticeId);
        controller.markRead(noticeId);
      },
    ),
    MarkAllReadFailure() => (
      AppString.snackbarMarkAllFailed,
      controller.markAllRead,
    ),
  };

  if (failure is MarkReadFailure) expanded.collapse();
  _show(
    context,
    SnackBar(
      content: Text(messageKey.tr()),
      action: SnackBarAction(
        label: AppString.snackbarRetry.tr(),
        onPressed: retry,
      ),
    ),
  );
}

// Shown when pull to refresh fails while the old list is still on screen.
void showRefreshFailedSnackBar(BuildContext context) {
  _show(context, SnackBar(content: Text(AppString.snackbarRefreshFailed.tr())));
}

void _show(BuildContext context, SnackBar snackBar) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(snackBar);
}
