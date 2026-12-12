import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:tenmin/features/notices/domain/entities/notice_feed.dart';
import 'package:tenmin/features/notices/domain/notice_failure.dart';
import 'package:tenmin/features/notices/domain/notice_repository.dart';
import 'package:tenmin/features/notices/presentation/controllers/save_failure.dart';

part 'notices_controller.g.dart';

// Loads the feed and applies optimistic read updates with per-notice rollback.
@Riverpod(keepAlive: true)
class NoticesController extends _$NoticesController {
  final Set<String> _pending = {};

  @override
  Future<NoticeFeed> build() =>
      ref.watch(noticeRepositoryProvider).fetchNotices();

  NoticeRepository get _repository => ref.read(noticeRepositoryProvider);

  // Pull to refresh; the old list stays on screen and errors surface through the state.
  Future<void> refresh() async {
    ref.invalidateSelf();
    try {
      await future;
    } on NoticeFailure {
      return;
    }
  }

  // Marks one notice read at once, then saves; ignores taps while that save is in flight.
  Future<void> markRead(String id) async {
    final notice = state.value?.notices.where((n) => n.id == id).firstOrNull;
    if (notice == null || notice.isRead || _pending.contains(id)) return;

    _pending.add(id);
    _setRead({id}, isRead: true);
    try {
      await _repository.markRead(id);
    } on NoticeFailure {
      _setRead({id}, isRead: false);
      ref.read(saveFailureEventsProvider.notifier).report(MarkReadFailure(id));
    } finally {
      _pending.remove(id);
    }
  }

  // Marks every unread notice read at once and rolls them all back if the save fails.
  Future<void> markAllRead() async {
    final notices = state.value?.notices ?? const [];
    final ids = {
      for (final n in notices)
        if (!n.isRead && !_pending.contains(n.id)) n.id,
    };
    if (ids.isEmpty) return;

    _pending.addAll(ids);
    _setRead(ids, isRead: true);
    try {
      await _repository.markAllRead(ids.toList());
    } on NoticeFailure {
      _setRead(ids, isRead: false);
      ref
          .read(saveFailureEventsProvider.notifier)
          .report(const MarkAllReadFailure());
    } finally {
      _pending.removeAll(ids);
    }
  }

  // Updates only the given ids on the latest state, so parallel saves never overwrite each other.
  void _setRead(Set<String> ids, {required bool isRead}) {
    final feed = state.value;
    if (feed == null) return;
    state = AsyncData(
      feed.copyWith(
        notices: [
          for (final n in feed.notices)
            ids.contains(n.id) ? n.copyWith(isRead: isRead) : n,
        ],
      ),
    );
  }
}
