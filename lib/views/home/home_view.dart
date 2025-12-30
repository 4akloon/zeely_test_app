import 'package:flutter/material.dart';
import 'package:zeely_test_app/generated/i18n/strings.g.dart';
import 'package:zeely_test_app/router/routes.dart';

import 'widgets/theme_selector.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return Scaffold(
      appBar: AppBar(title: Text(t.home.title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          spacing: 16,
          children: [
            const ThemeSelector(),
            FilledButton(
              onPressed: () => const AvatarsRoute().push(context),
              child: Text(t.home.goToAvatars),
            ),
          ],
        ),
      ),
    );
  }
}
