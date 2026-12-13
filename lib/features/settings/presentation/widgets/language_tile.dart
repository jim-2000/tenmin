import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:tenmin/core/localization/app_locales.dart';
import 'package:tenmin/core/localization/app_string.dart';
import 'package:tenmin/features/settings/presentation/widgets/option_sheet.dart';
import 'package:tenmin/features/settings/presentation/widgets/settings_tile.dart';
import 'package:tenmin/features/settings/presentation/widgets/settings_value.dart';

// Language row: shows the current language and opens an English / বাংলা picker.
class LanguageTile extends StatelessWidget {
  const LanguageTile({super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsTile(
      icon: Icons.language_rounded,
      title: AppString.settingsLanguage.tr(),
      trailing: SettingsValue(value: AppLocales.nativeName(context.locale)),
      onTap: () => _pick(context),
    );
  }

  Future<void> _pick(BuildContext context) async {
    final picked = await showOptionSheet<Locale>(
      context: context,
      title: AppString.settingsLanguage.tr(),
      selected: context.locale,
      options: [
        for (final locale in AppLocales.supported)
          (value: locale, label: AppLocales.nativeName(locale)),
      ],
    );
    if (picked != null && context.mounted) await context.setLocale(picked);
  }
}
