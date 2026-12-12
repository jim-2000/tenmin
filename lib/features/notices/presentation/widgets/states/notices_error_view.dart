import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:tenmin/core/localization/app_string.dart';
import 'package:tenmin/core/theme/theme_context.dart';
import 'package:tenmin/core/widgets/state_view.dart';
import 'package:tenmin/features/notices/presentation/controllers/notices_controller.dart';

// Error state with a friendly message and Retry; never shows the raw error.
class NoticesErrorView extends ConsumerWidget {
  const NoticesErrorView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return StateView(
      icon: Icons.warning_amber_rounded,
      iconColor: context.colors.error,
      iconBackground: context.colors.errorContainer,
      title: AppString.errorTitle.tr(),
      message: AppString.errorSubtitle.tr(),
      action: FilledButton(
        onPressed: () => ref.invalidate(noticesControllerProvider),
        child: Text(AppString.errorRetry.tr()),
      ),
    );
  }
}
