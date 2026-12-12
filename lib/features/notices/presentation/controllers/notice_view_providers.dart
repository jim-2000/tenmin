import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:tenmin/features/notices/domain/entities/notice.dart';
import 'package:tenmin/features/notices/presentation/controllers/notice_filter.dart';
import 'package:tenmin/features/notices/presentation/controllers/notices_controller.dart';

part 'notice_view_providers.g.dart';

// Currently selected filter chip.
@riverpod
class SelectedFilter extends _$SelectedFilter {
  @override
  NoticeFilter build() => NoticeFilter.all;

  void select(NoticeFilter filter) {
    state = filter;
    ref.read(expandedNoticeProvider.notifier).collapse();
  }
}

// Id of the notice that is open in place; only one card is expanded at a time.
@riverpod
class ExpandedNotice extends _$ExpandedNotice {
  @override
  String? build() => null;

  void toggle(String id) => state = state == id ? null : id;

  void open(String id) => state = id;

  void collapse() => state = null;
}

// Notices for the selected filter; the open card stays visible even after it turns read.
@riverpod
List<Notice> visibleNotices(Ref ref) {
  final notices = ref.watch(noticesControllerProvider).value?.notices;
  final filter = ref.watch(selectedFilterProvider);
  final expandedId = ref.watch(expandedNoticeProvider);
  return [
    for (final notice in notices ?? const <Notice>[])
      if (filter.matches(notice) || notice.id == expandedId) notice,
  ];
}

// Unread count for the badge; updates the moment a notice is opened.
@riverpod
int unreadCount(Ref ref) =>
    ref.watch(noticesControllerProvider).value?.unreadCount ?? 0;

// Server clock of the last load, used for relative times.
@riverpod
DateTime serverTime(Ref ref) =>
    ref.watch(noticesControllerProvider).value?.serverTime ?? DateTime.now();
