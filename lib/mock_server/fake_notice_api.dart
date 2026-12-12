import 'dart:convert';

import 'package:flutter/services.dart';

import 'package:tenmin/core/network/url_container.dart';
import 'package:tenmin/mock_server/fake_api_exception.dart';
import 'package:tenmin/features/notices/domain/mock_api_switch.dart';

// Plain fake server: reads the local JSON once, keeps read flags in memory and answers after a delay.
class FakeNoticeApi implements MockApiSwitch {
  FakeNoticeApi({
    Future<String> Function()? loadJson,
    this.loadDelay = const Duration(seconds: 5),
    this.saveDelay = const Duration(milliseconds: 800),
  }) : _loadJson = loadJson ?? (() => rootBundle.loadString(assetPath));

  static const String assetPath = 'assets/mock/notices.json';

  final Future<String> Function() _loadJson;
  final Duration loadDelay;
  final Duration saveDelay;
  List<Map<String, dynamic>>? _table;

  @override
  bool failNextLoad = false;

  @override
  bool failNextSave = false;

  @override
  bool emptyNextLoad = false;

  // GET /notices and GET /notices?filter=unread
  Future<Map<String, dynamic>> getNotices({String? filter}) async {
    await Future<void>.delayed(loadDelay);
    if (_consumeFailLoad()) {
      throw const FakeApiException();
    }
    final table = await _notices();
    final empty = _consumeEmptyLoad();
    final unreadOnly = filter == UrlContainer.unreadFilter;
    final rows = empty
        ? const <Map<String, dynamic>>[]
        : table.where((row) => !unreadOnly || row['is_read'] == false);

    return {
      'server_time': DateTime.now().toUtc().toIso8601String(),
      'notices': rows.map(Map<String, dynamic>.of).toList(),
    };
  }

  // POST /notices/{id}/read
  Future<Map<String, dynamic>> markRead(String id) async {
    await _beforeSave();
    final table = await _notices();
    final row = table.where((row) => row['id'] == id).firstOrNull;
    if (row == null) throw const FakeApiException(404);
    row['is_read'] = true;
    return {'id': id, 'is_read': true};
  }

  // POST /notices/read-all
  Future<Map<String, dynamic>> markAllRead() async {
    await _beforeSave();
    final table = await _notices();
    final unread = table.where((row) => row['is_read'] == false).toList();
    for (final row in unread) {
      row['is_read'] = true;
    }
    return {'updated': unread.length};
  }

  Future<void> _beforeSave() async {
    await Future<void>.delayed(saveDelay);
    if (_consumeFailSave()) {
      throw const FakeApiException();
    }
  }

  // Loads and caches the JSON table, newest notice first.
  Future<List<Map<String, dynamic>>> _notices() async {
    final cached = _table;
    if (cached != null) return cached;
    final json = jsonDecode(await _loadJson()) as Map<String, dynamic>;
    final rows = (json['notices'] as List).cast<Map<String, dynamic>>().toList()
      ..sort((a, b) => _publishedAt(b).compareTo(_publishedAt(a)));
    return _table = rows;
  }

  DateTime _publishedAt(Map<String, dynamic> row) =>
      DateTime.parse(row['published_at'] as String);

  // Each consume method returns the switch value and resets it, so a switch fires only once.
  bool _consumeFailLoad() {
    final value = failNextLoad;
    failNextLoad = false;
    return value;
  }

  bool _consumeFailSave() {
    final value = failNextSave;
    failNextSave = false;
    return value;
  }

  bool _consumeEmptyLoad() {
    final value = emptyNextLoad;
    emptyNextLoad = false;
    return value;
  }
}
