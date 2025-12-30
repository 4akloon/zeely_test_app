import 'package:flutter/material.dart';
import 'package:zeely_test_app/generated/i18n/strings.g.dart';

class AvatarsAppBar extends StatelessWidget {
  const AvatarsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t;

    return SliverAppBar.medium(
      title: Text(t.avatars.title),
    );
  }
}
