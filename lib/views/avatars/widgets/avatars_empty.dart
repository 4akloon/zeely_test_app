import 'package:flutter/material.dart';
import 'package:zeely_test_app/generated/assets.gen.dart';
import 'package:zeely_test_app/generated/i18n/strings.g.dart';

class AvatarsEmpty extends StatelessWidget {
  const AvatarsEmpty({super.key, this.onResetFilters});

  final VoidCallback? onResetFilters;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final textTheme = Theme.of(context).textTheme;

    return SliverFillRemaining(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Assets.images.avatarsEmpty.image(height: 165, width: 165),
              Text(
                onResetFilters != null
                    ? t.avatars.noAvatarsWithFilters
                    : t.avatars.noAvatars,
                style: textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              if (onResetFilters case final callback?)
                Padding(
                  padding: const EdgeInsets.only(top: 24),
                  child: OutlinedButton(
                    onPressed: callback,
                    child: Text(t.avatars.clearFilters),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
