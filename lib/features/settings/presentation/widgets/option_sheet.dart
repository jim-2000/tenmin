import 'package:flutter/material.dart';

import 'package:tenmin/core/theme/theme_context.dart';

// One choice in an option picker.
typedef SettingsOption<T> = ({T value, String label});

// Opens a small picker and returns the chosen value, or null when dismissed.
Future<T?> showOptionSheet<T>({
  required BuildContext context,
  required String title,
  required List<SettingsOption<T>> options,
  required T selected,
}) {
  return showModalBottomSheet<T>(
    context: context,
    showDragHandle: true,
    builder: (_) =>
        OptionSheet<T>(title: title, options: options, selected: selected),
  );
}

// Picker body: a title and a row per option with a check on the current one.
class OptionSheet<T> extends StatelessWidget {
  const OptionSheet({
    super.key,
    required this.title,
    required this.options,
    required this.selected,
  });

  final String title;
  final List<SettingsOption<T>> options;
  final T selected;

  @override
  Widget build(BuildContext context) {
    final dimension = context.dimension;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          dimension.sm,
          0,
          dimension.sm,
          dimension.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.all(dimension.sm),
              child: Text(
                title,
                style: context.text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            for (final option in options)
              OptionRow<T>(option: option, selected: option.value == selected),
          ],
        ),
      ),
    );
  }
}

// A single option; tapping it closes the picker with that value.
class OptionRow<T> extends StatelessWidget {
  const OptionRow({super.key, required this.option, required this.selected});

  final SettingsOption<T> option;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(option.label),
      selected: selected,
      trailing: selected ? const Icon(Icons.check_rounded) : null,
      onTap: () => Navigator.of(context).pop(option.value),
    );
  }
}
