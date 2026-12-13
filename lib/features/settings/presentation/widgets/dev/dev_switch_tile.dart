import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:tenmin/features/settings/presentation/widgets/settings_tile.dart';

// Settings row with a switch bound to a plain mutable flag; setState redraws it after a toggle.
class DevSwitchTile extends StatefulWidget {
  const DevSwitchTile({
    super.key,
    required this.icon,
    required this.labelKey,
    required this.read,
    required this.write,
  });

  final IconData icon;
  final String labelKey;
  final bool Function() read;
  final void Function(bool value) write;

  @override
  State<DevSwitchTile> createState() => _DevSwitchTileState();
}

class _DevSwitchTileState extends State<DevSwitchTile> {
  @override
  Widget build(BuildContext context) {
    final value = widget.read();
    return SettingsTile(
      icon: widget.icon,
      title: widget.labelKey.tr(),
      onTap: () => _set(!value),
      trailing: Switch(value: value, onChanged: _set),
    );
  }

  void _set(bool value) => setState(() => widget.write(value));
}
