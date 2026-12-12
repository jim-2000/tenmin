import 'package:tenmin/core/localization/app_string.dart';
import 'package:tenmin/features/notices/domain/entities/notice.dart';
import 'package:tenmin/features/notices/domain/entities/notice_category.dart';

// Filter chips shown above the list: read state plus the bonus category filters.
enum NoticeFilter {
  all(AppString.filterAll),
  unread(AppString.filterUnread),
  exams(AppString.filterExams),
  classes(AppString.filterClasses),
  general(AppString.filterGeneral);

  const NoticeFilter(this.labelKey);

  final String labelKey;

  bool matches(Notice notice) => switch (this) {
    NoticeFilter.all => true,
    NoticeFilter.unread => !notice.isRead,
    NoticeFilter.exams => notice.category == NoticeCategory.exams,
    NoticeFilter.classes => notice.category == NoticeCategory.classes,
    NoticeFilter.general => notice.category == NoticeCategory.general,
  };
}
