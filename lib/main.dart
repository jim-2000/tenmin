import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:tenmin/app.dart';
import 'package:tenmin/core/localization/app_locales.dart';
import 'package:tenmin/core/storage/local_storage.dart';
import 'package:tenmin/features/notices/data/notice_data_module.dart';

// Composition root: prepares storage and localization, then wires the data layer into Riverpod.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await initializeDateFormatting();
  final readFlags = await LocalStorage.openReadFlags();

  runApp(
    EasyLocalization(
      supportedLocales: AppLocales.supported,
      path: AppLocales.path,
      fallbackLocale: AppLocales.en,
      child: ProviderScope(
        retry: (_, _) => null,
        overrides: noticeOverrides(readFlags),
        child: const App(),
      ),
    ),
  );
}
