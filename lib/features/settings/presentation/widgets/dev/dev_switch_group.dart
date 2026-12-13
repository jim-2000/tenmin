import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:tenmin/core/localization/app_string.dart';
import 'package:tenmin/features/notices/domain/mock_api_switch.dart';
import 'package:tenmin/features/settings/presentation/widgets/dev/dev_switch_tile.dart';
import 'package:tenmin/features/settings/presentation/widgets/settings_group.dart';

// Dev-only group: switches that make the next mock load or save fail once, or return empty.
class DevSwitchGroup extends ConsumerWidget {
  const DevSwitchGroup({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final api = ref.watch(mockApiSwitchProvider);
    return SettingsGroup(
      title: AppString.devTitle.tr(),
      footer: AppString.devSubtitle.tr(),
      children: [
        DevSwitchTile(
          icon: Icons.cloud_off_outlined,
          labelKey: AppString.devFailNextLoad,
          read: () => api.failNextLoad,
          write: (value) => api.failNextLoad = value,
        ),
        DevSwitchTile(
          icon: Icons.sync_problem_rounded,
          labelKey: AppString.devFailNextSave,
          read: () => api.failNextSave,
          write: (value) => api.failNextSave = value,
        ),
        DevSwitchTile(
          icon: Icons.inbox_outlined,
          labelKey: AppString.devEmptyNextLoad,
          read: () => api.emptyNextLoad,
          write: (value) => api.emptyNextLoad = value,
        ),
      ],
    );
  }
}
