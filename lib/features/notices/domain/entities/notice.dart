import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:tenmin/features/notices/domain/entities/localized_text.dart';
import 'package:tenmin/features/notices/domain/entities/notice_category.dart';

part 'notice.freezed.dart';
part 'notice.g.dart';

// A single notice; fromJson reads the API shape directly (snake_case keys via build.yaml).
@freezed
abstract class Notice with _$Notice {
  const factory Notice({
    required String id,
    @JsonKey(unknownEnumValue: NoticeCategory.general)
    required NoticeCategory category,
    @JsonKey(readValue: LocalizedText.readFlat) required LocalizedText title,
    @JsonKey(readValue: LocalizedText.readFlat) required LocalizedText body,
    required DateTime publishedAt,
    required bool isRead,
    String? link,
  }) = _Notice;

  factory Notice.fromJson(Map<String, dynamic> json) => _$NoticeFromJson(json);
}
