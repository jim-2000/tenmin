import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:tenmin/features/notices/domain/entities/notice_feed.dart';

part 'notice_repository.g.dart';

// Contract the presentation layer depends on; the data layer provides the implementation.
abstract interface class NoticeRepository {
  Future<NoticeFeed> fetchNotices();

  Future<void> markRead(String id);

  Future<void> markAllRead(List<String> ids);
}

// Overridden in main.dart with the real implementation, so screens never import the data layer.
@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) =>
    throw UnimplementedError('noticeRepositoryProvider must be overridden');
