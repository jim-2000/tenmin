import 'package:flutter/material.dart';

import 'package:tenmin/core/localization/app_string.dart';
import 'package:tenmin/features/notices/domain/entities/notice_category.dart';

// Icon and label key per category, kept in presentation so the domain stays UI-free.
extension NoticeCategoryUi on NoticeCategory {
  IconData get icon => switch (this) {
    NoticeCategory.exams => Icons.campaign_outlined,
    NoticeCategory.classes => Icons.videocam_outlined,
    NoticeCategory.general => Icons.description_outlined,
  };

  String get labelKey => switch (this) {
    NoticeCategory.exams => AppString.filterExams,
    NoticeCategory.classes => AppString.filterClasses,
    NoticeCategory.general => AppString.filterGeneral,
  };
}
