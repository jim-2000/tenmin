import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:tenmin/features/notices/domain/entities/notice.dart';

part 'notice_feed.freezed.dart';
part 'notice_feed.g.dart';

// Response of GET /notices: the list plus the server clock used for "2 h ago" style times.
@freezed
abstract class NoticeFeed with _$NoticeFeed {
  const NoticeFeed._();

  const factory NoticeFeed({
    required DateTime serverTime,
    required List<Notice> notices,
  }) = _NoticeFeed;

  factory NoticeFeed.fromJson(Map<String, dynamic> json) =>
      _$NoticeFeedFromJson(json);

  int get unreadCount => notices.where((notice) => !notice.isRead).length;
}
