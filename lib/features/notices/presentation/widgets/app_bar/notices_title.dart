import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:tenmin/core/localization/app_string.dart';
import 'package:tenmin/core/theme/theme_context.dart';
import 'package:tenmin/features/notices/presentation/widgets/app_bar/unread_badge.dart';

// "Notices" heading with the unread badge beside it.
class NoticesTitle extends StatelessWidget {
  const NoticesTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: context.dimension.sm,
      children: [
        Flexible(
          child: Text(
            AppString.noticesTitle.tr(),
            overflow: TextOverflow.ellipsis,
            style: context.text.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const UnreadBadge(),
      ],
    );
  }
}
