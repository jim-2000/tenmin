import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:tenmin/core/localization/app_string.dart';
import 'package:tenmin/core/theme/theme_context.dart';

// Filled "New" pill, so unread is clear from text and shape, not colour alone.
class NewTag extends StatelessWidget {
  const NewTag({super.key});

  @override
  Widget build(BuildContext context) {
    final dimension = context.dimension;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: dimension.sm,
        vertical: dimension.xxs,
      ),
      decoration: ShapeDecoration(
        color: context.colors.primary,
        shape: const StadiumBorder(),
      ),
      child: Text(
        AppString.noticesNew.tr(),
        style: context.text.labelSmall?.copyWith(
          color: context.colors.onPrimary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
