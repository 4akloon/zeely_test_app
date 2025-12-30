import 'package:flutter/material.dart';
import 'package:zeely_test_app/models/avatar_model.dart';

import 'avatar_card.dart';

class AvatarSliverGrid extends StatelessWidget {
  const AvatarSliverGrid({super.key, required this.avatars});

  final List<AvatarModel> avatars;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      sliver: SliverGrid.builder(
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 150,
          childAspectRatio: 112 / 152,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: avatars.length,
        itemBuilder: (context, index) => AvatarCard(avatar: avatars[index]),
      ),
    );
  }
}
