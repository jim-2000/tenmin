import 'package:hive_ce/hive_ce.dart';

// Persists read flags in Hive (key: notice id, value: isRead) so they survive a restart.
class NoticeLocalSource {
  NoticeLocalSource(this._box);

  final Box<bool> _box;

  bool? readFlag(String id) => _box.get(id);

  Future<void> saveRead(List<String> ids) =>
      _box.putAll({for (final id in ids) id: true});
}
