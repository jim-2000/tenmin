import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:tenmin/core/localization/app_string.dart';
import 'package:tenmin/core/theme/theme_context.dart';
import 'package:tenmin/env.dart';
import 'package:tenmin/features/settings/presentation/widgets/app_info_footer.dart';
import 'package:tenmin/features/settings/presentation/widgets/appearance_tile.dart';
import 'package:tenmin/features/settings/presentation/widgets/dev/dev_switch_group.dart';
import 'package:tenmin/features/settings/presentation/widgets/language_tile.dart';
import 'package:tenmin/features/settings/presentation/widgets/settings_group.dart';

// Preferences group, the developer group (only when Env.isDev) and the app info footer.
class SettingsBody extends StatelessWidget {
  const SettingsBody({super.key});

  @override
  Widget build(BuildContext context) {
    final dimension = context.dimension;
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: EdgeInsets.all(dimension.lg),
            children: [
              SettingsGroup(title: AppString.settingsPreferences.tr(), children: const [AppearanceTile(), LanguageTile()]),
              if (Env.isDev) ...[SizedBox(height: dimension.xl), const DevSwitchGroup()],
              SizedBox(height: dimension.xxl),
            ],
          ),
        ),
        const AppInfoFooter(),
        SizedBox(height: dimension.xxl),
      ],
    );
  }
}
