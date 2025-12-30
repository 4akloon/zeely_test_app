import 'package:flutter/material.dart';
import 'package:zeely_test_app/generated/assets.gen.dart';
import 'package:zeely_test_app/themes/app_colors.dart';

import 'outlined_container.dart';

class ResetFilterButton extends StatelessWidget {
  const ResetFilterButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return OutlinedContainer(
      onTap: onTap,
      padding: const EdgeInsets.all(6),
      child: Assets.icons.close.svg(
        height: 24,
        width: 24,
        colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
      ),
    );
  }
}
