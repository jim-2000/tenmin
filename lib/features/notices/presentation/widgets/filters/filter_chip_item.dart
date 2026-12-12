import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:tenmin/core/theme/theme_context.dart';
import 'package:tenmin/features/notices/presentation/controllers/notice_filter.dart';
import 'package:tenmin/features/notices/presentation/controllers/notice_view_providers.dart';

// One selectable filter chip.
class FilterChipItem extends ConsumerWidget {
  const FilterChipItem({super.key, required this.filter});

  final NoticeFilter filter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedFilterProvider) == filter;
    return ChoiceChip(
      label: Text(filter.labelKey.tr()),
      selected: selected,
      showCheckmark: false,
      labelStyle: context.text.labelLarge?.copyWith(
        color: selected ? context.colors.onPrimary : context.colors.onSurface,
      ),
      onSelected: (_) =>
          ref.read(selectedFilterProvider.notifier).select(filter),
    );
  }
}
