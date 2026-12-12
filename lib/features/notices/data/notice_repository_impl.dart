import 'package:dio/dio.dart';

import 'package:tenmin/features/notices/data/sources/notice_local_source.dart';
import 'package:tenmin/features/notices/data/sources/notice_remote_source.dart';
import 'package:tenmin/features/notices/domain/entities/notice_feed.dart';
import 'package:tenmin/features/notices/domain/notice_failure.dart';
import 'package:tenmin/features/notices/domain/notice_repository.dart';

// Combines the remote API with local read flags (Hive wins) and turns transport errors into NoticeFailure.
class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl(this._remote, this._local);

  final NoticeRemoteSource _remote;
  final NoticeLocalSource _local;

  @override
  Future<NoticeFeed> fetchNotices() => _guard(() async {
    final feed = await _remote.fetchNotices();
    return feed.copyWith(
      notices: [
        for (final notice in feed.notices)
          notice.copyWith(isRead: _local.readFlag(notice.id) ?? notice.isRead),
      ],
    );
  });

  @override
  Future<void> markRead(String id) => _guard(() async {
    await _remote.markRead(id);
    await _local.saveRead([id]);
  });

  @override
  Future<void> markAllRead(List<String> ids) => _guard(() async {
    await _remote.markAllRead();
    await _local.saveRead(ids);
  });

  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on DioException catch (error) {
      throw NoticeFailure(_typeOf(error));
    } on FormatException {
      throw const NoticeFailure(NoticeFailureType.server);
    } on TypeError {
      // fromJson throws TypeError when the response shape is wrong.
      throw const NoticeFailure(NoticeFailureType.server);
    }
  }

  NoticeFailureType _typeOf(DioException error) => switch (error.type) {
    DioExceptionType.connectionError ||
    DioExceptionType.connectionTimeout ||
    DioExceptionType.receiveTimeout ||
    DioExceptionType.sendTimeout => NoticeFailureType.network,
    DioExceptionType.badResponse => NoticeFailureType.server,
    _ => NoticeFailureType.unknown,
  };
}
