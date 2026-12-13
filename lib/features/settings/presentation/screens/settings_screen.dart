import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:tenmin/core/localization/app_string.dart';
import 'package:tenmin/features/settings/presentation/widgets/settings_body.dart';

// Settings page opened from the notices app bar.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppString.settingsTitle.tr())),
      body: const SettingsBody(),
    );
  }
}
