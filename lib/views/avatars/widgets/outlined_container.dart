import 'package:flutter/material.dart';
import 'package:zeely_test_app/themes/app_colors.dart';

class OutlinedContainer extends StatelessWidget {
  const OutlinedContainer({
    super.key,
    this.padding,
    required this.child,
    this.onTap,
  });

  final EdgeInsets? padding;
  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    final borderRadius = BorderRadius.circular(8);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: borderRadius,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 36),
          child: Ink(
            padding: padding,
            decoration: BoxDecoration(
              color: colors.background,
              border: Border.all(color: colors.grayLight),
              borderRadius: borderRadius,
            ),
            child: Center(child: child),
          ),
        ),
      ),
    );
  }
}
