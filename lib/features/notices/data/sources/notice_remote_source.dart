import 'package:dio/dio.dart';

import 'package:tenmin/core/network/url_container.dart';
import 'package:tenmin/features/notices/domain/entities/notice_feed.dart';

// Talks to the notice API over Dio; save calls only need a 200, so their bodies are not parsed.
class NoticeRemoteSource {
  NoticeRemoteSource(this._dio);

  final Dio _dio;

  Future<NoticeFeed> fetchNotices({bool unreadOnly = false}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      UrlContainer.notices,
      queryParameters: unreadOnly
          ? {UrlContainer.filterKey: UrlContainer.unreadFilter}
          : null,
    );
    return NoticeFeed.fromJson(response.data!);
  }

  Future<void> markRead(String id) =>
      _dio.post<void>(UrlContainer.markRead(id));

  Future<void> markAllRead() => _dio.post<void>(UrlContainer.readAll);
}
