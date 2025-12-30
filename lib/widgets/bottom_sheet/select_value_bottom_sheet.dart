import 'package:flutter/material.dart';
import 'package:zeely_test_app/generated/i18n/strings.g.dart';

import 'app_bottom_sheet.dart';
import 'selectable_item.dart';

Future<void> showSelectValueBottomSheet<T>(
  BuildContext context, {
  required Iterable<T> values,
  required String Function(BuildContext context) title,
  required Widget Function(BuildContext context, T value) itemTitle,
  Widget? Function(BuildContext context, T value)? itemSubtitle,
  Set<T>? selectedValues,
  required void Function(Set<T> values) onSelected,
}) => AppBottomSheet.show<Set<T>>(
  context,
  (context) => SelectValueBottomSheet<T>(
    title: title,
    values: values,
    itemTitle: itemTitle,
    itemSubtitle: itemSubtitle,
    selectedValues: selectedValues,
  ),
).then(
  (value) => switch (value) {
    final values? => onSelected(values),
    null => null,
  },
);

class SelectValueBottomSheet<T> extends StatefulWidget {
  const SelectValueBottomSheet({
    super.key,
    required this.values,
    required this.title,
    required this.itemTitle,
    required this.itemSubtitle,
    this.selectedValues,
  });

  final Iterable<T> values;
  final String Function(BuildContext context) title;
  final Widget Function(BuildContext context, T value) itemTitle;
  final Widget? Function(BuildContext context, T value)? itemSubtitle;
  final Set<T>? selectedValues;

  @override
  State<SelectValueBottomSheet<T>> createState() =>
      _SelectValueBottomSheetState();
}

class _SelectValueBottomSheetState<T> extends State<SelectValueBottomSheet<T>> {
  late Set<T> selectedValues = Set.from(widget.selectedValues ?? {});

  void onSelected(T value) {
    setState(() {
      if (selectedValues.contains(value)) {
        selectedValues.remove(value);
      } else {
        selectedValues.add(value);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final textTheme = Theme.of(context).textTheme;

    return AppBottomSheet(
      title: widget.title(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (index, value) in widget.values.indexed) ...[
            if (index > 0) const SizedBox(height: 12),
            SelectableItem(
              title: widget.itemTitle(context, value),
              subtitle: widget.itemSubtitle?.call(context, value),
              isSelected: selectedValues.contains(value),
              onTap: () => onSelected(value),
            ),
          ],
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => Navigator.pop(context, selectedValues),
            style: ButtonStyle(
              minimumSize: WidgetStateProperty.all(const Size.fromHeight(62)),
              textStyle: WidgetStateProperty.all(textTheme.labelLarge),
            ),
            child: Text(t.common.save),
          ),
        ],
      ),
    );
  }
}
