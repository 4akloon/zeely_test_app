import 'package:flutter/material.dart';
import 'package:zeely_test_app/generated/assets.gen.dart';
import 'package:zeely_test_app/themes/app_colors.dart';
import 'outlined_container.dart';

class FilterButton extends StatelessWidget {
  const FilterButton({
    super.key,
    required this.title,
    required this.count,
    required this.onTap,
  });

  final String title;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return OutlinedContainer(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: textTheme.bodyMedium?.copyWith(color: colors.primary),
          ),
          if (count > 0)
            Padding(
              padding: const EdgeInsets.only(left: 4),
              child: Container(
                constraints: const BoxConstraints(minWidth: 16, minHeight: 16),

                decoration: BoxDecoration(
                  color: colors.primary,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  '$count',
                  style: textTheme.bodyLarge?.copyWith(
                    color: colors.background,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          const SizedBox(width: 12),
          Assets.icons.arrowDown.svg(
            height: 12,
            width: 12,
            colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
          ),
        ],
      ),
    );
  }
}
