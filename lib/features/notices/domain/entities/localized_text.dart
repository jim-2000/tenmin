import 'package:freezed_annotation/freezed_annotation.dart';

part 'localized_text.freezed.dart';
part 'localized_text.g.dart';

// Text that the API sends in both English and Bangla.
@freezed
abstract class LocalizedText with _$LocalizedText {
  const LocalizedText._();

  const factory LocalizedText({required String en, required String bn}) =
      _LocalizedText;

  factory LocalizedText.fromJson(Map<String, dynamic> json) =>
      _$LocalizedTextFromJson(json);

  // Collects flat "<key>_en" and "<key>_bn" API fields into one object, used with JsonKey.readValue.
  static Object? readFlat(Map<dynamic, dynamic> json, String key) => {
    'en': json['${key}_en'],
    'bn': json['${key}_bn'],
  };

  // Picks the Bangla text for "bn" and English for anything else.
  String of(String languageCode) => languageCode == 'bn' ? bn : en;
}
