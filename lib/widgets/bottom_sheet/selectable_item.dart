import 'package:flutter/material.dart';
import 'package:zeely_test_app/themes/app_colors.dart';

class SelectableItem extends StatelessWidget {
  const SelectableItem({
    super.key,
    required this.title,
    this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  final Widget title;
  final Widget? subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Row(
      spacing: 8,
      children: [
        Expanded(
          child: GestureDetector(
            onTap: onTap,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              spacing: 4,
              children: [
                DefaultTextStyle.merge(
                  style: textTheme.bodyMedium,
                  child: title,
                ),
                if (subtitle case final subtitle?)
                  DefaultTextStyle.merge(
                    style: textTheme.labelSmall,
                    child: subtitle,
                  ),
              ],
            ),
          ),
        ),
        Checkbox(
          value: isSelected,
          onChanged: (value) => onTap(),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          side: BorderSide(color: colors.grayMid),
        ),
      ],
    );
  }
}
