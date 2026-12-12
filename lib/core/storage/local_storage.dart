import 'package:hive_ce_flutter/hive_ce_flutter.dart';

// Opens Hive boxes once at startup, before the app is shown.
abstract final class LocalStorage {
  static const String readFlagsBox = 'read_flags';

  static Future<Box<bool>> openReadFlags() async {
    await Hive.initFlutter();
    return Hive.openBox<bool>(readFlagsBox);
  }
}
