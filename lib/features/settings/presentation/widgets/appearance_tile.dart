import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:tenmin/core/localization/app_string.dart';
import 'package:tenmin/core/theme/theme_mode_controller.dart';
import 'package:tenmin/features/settings/presentation/utils/theme_mode_ui.dart';
import 'package:tenmin/features/settings/presentation/widgets/option_sheet.dart';
import 'package:tenmin/features/settings/presentation/widgets/settings_tile.dart';
import 'package:tenmin/features/settings/presentation/widgets/settings_value.dart';

// Appearance row: shows the current theme and opens a System / Light / Dark picker.
class AppearanceTile extends ConsumerWidget {
  const AppearanceTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeControllerProvider);
    return SettingsTile(
      icon: Icons.dark_mode_outlined,
      title: AppString.settingsAppearance.tr(),
      trailing: SettingsValue(value: mode.labelKey.tr()),
      onTap: () => _pick(context, ref, mode),
    );
  }

  Future<void> _pick(
    BuildContext context,
    WidgetRef ref,
    ThemeMode mode,
  ) async {
    final picked = await showOptionSheet<ThemeMode>(
      context: context,
      title: AppString.settingsAppearance.tr(),
      selected: mode,
      options: [
        for (final value in ThemeMode.values)
          (value: value, label: value.labelKey.tr()),
      ],
    );
    if (picked != null) {
      ref.read(themeModeControllerProvider.notifier).select(picked);
    }
  }
}
