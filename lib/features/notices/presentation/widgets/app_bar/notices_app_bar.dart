import 'package:flutter/material.dart';

import 'package:tenmin/features/notices/presentation/widgets/app_bar/mark_all_read_button.dart';
import 'package:tenmin/features/notices/presentation/widgets/app_bar/notices_title.dart';
import 'package:tenmin/features/settings/presentation/widgets/settings_button.dart';

// Top bar: title with badge, Mark all read and settings.
class NoticesAppBar extends StatelessWidget implements PreferredSizeWidget {
  const NoticesAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const NoticesTitle(),
      actions: const [MarkAllReadButton(), SettingsButton()],
    );
  }
}
