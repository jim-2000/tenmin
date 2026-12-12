import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:tenmin/core/localization/app_string.dart';

// Turns a timestamp into "2 h ago", "Yesterday", "Mon" or "Dec 3" in the active language.
String relativeTime(DateTime time, DateTime now, Locale locale) {
  final tag = locale.toLanguageTag();
  final local = time.toLocal();
  final current = now.toLocal();
  final diff = current.difference(local);
  final number = NumberFormat.decimalPattern(tag);
  final days = DateUtils.dateOnly(current)
      .difference(DateUtils.dateOnly(local))
      .inDays;

  if (diff.inMinutes < 1) return tr(AppString.timeJustNow);
  if (diff.inHours < 1) {
    return tr(AppString.timeMinutesAgo, args: [number.format(diff.inMinutes)]);
  }
  if (days == 0) {
    return tr(AppString.timeHoursAgo, args: [number.format(diff.inHours)]);
  }
  if (days == 1) return tr(AppString.timeYesterday);
  if (days < 7) return DateFormat.E(tag).format(local);
  return DateFormat.MMMd(tag).format(local);
}
