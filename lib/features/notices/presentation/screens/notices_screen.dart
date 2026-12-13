import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:tenmin/features/notices/presentation/controllers/notices_controller.dart';
import 'package:tenmin/features/notices/presentation/controllers/save_failure.dart';
import 'package:tenmin/features/notices/presentation/widgets/app_bar/notices_app_bar.dart';
import 'package:tenmin/features/notices/presentation/widgets/notice_snackbars.dart';
import 'package:tenmin/features/notices/presentation/widgets/notices_body.dart';

// The single notice board screen; also turns failures into kind snackbars.
class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(saveFailureEventsProvider, (_, failure) {
      if (failure != null) showSaveFailureSnackBar(context, ref, failure);
    });
    ref.listen(noticesControllerProvider, (previous, next) {
      final refreshFailed =
          previous?.isLoading == true &&
          !next.isLoading &&
          next.hasError &&
          next.hasValue;
      if (refreshFailed) showRefreshFailedSnackBar(context);
    });

    return const Scaffold(appBar: NoticesAppBar(), body: NoticesBody());
  }
}
