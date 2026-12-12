import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:tenmin/core/localization/app_string.dart';
import 'package:tenmin/core/theme/theme_context.dart';
import 'package:tenmin/features/notices/presentation/widgets/card/attachment_label.dart';

// Bonus: file-style tile showing the linked file name when a notice carries a link.
class AttachmentTile extends StatelessWidget {
  const AttachmentTile({super.key, required this.link});

  final String link;

  @override
  Widget build(BuildContext context) {
    final dimension = context.dimension;
    final colors = context.colors;
    final segments = Uri.tryParse(link)?.pathSegments ?? const <String>[];

    return Semantics(
      label: AppString.noticesAttachment.tr(),
      child: Container(
        padding: EdgeInsets.all(dimension.sm),
        decoration: BoxDecoration(
          color: colors.surfaceContainer,
          borderRadius: BorderRadius.circular(dimension.radiusMd),
          border: Border.all(color: colors.outlineVariant),
        ),
        child: Row(
          spacing: dimension.md,
          children: [
            Icon(Icons.description_outlined, color: colors.primary),
            Expanded(
              child: AttachmentLabel(
                name: segments.isEmpty ? link : segments.last,
              ),
            ),
            Icon(Icons.attach_file, size: 18, color: colors.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}
