import 'package:flutter/material.dart';
import 'package:zeely_test_app/generated/i18n/strings.g.dart';
import 'package:zeely_test_app/models/avatar_model.dart';
import 'package:zeely_test_app/themes/app_colors.dart';

class AvatarCard extends StatelessWidget {
  const AvatarCard({super.key, required this.avatar});

  final AvatarModel avatar;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    return Container(
      key: ValueKey(avatar.id),
      decoration: BoxDecoration(
        color: colors.grayLight,
        borderRadius: BorderRadius.circular(8),
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            avatar.imageUrl,
            fit: BoxFit.cover,
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
              gradient: LinearGradient(
                begin: Alignment.center,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.8),
                ],
                stops: const [0, 1],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    avatar.name,
                    style: textTheme.labelMedium?.copyWith(
                      color: colors.onCard,
                    ),
                  ),
                  Text(
                    [
                      avatar.gender.title(t),
                      avatar.age.toString(),
                    ].join(' · '),
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onCard,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
