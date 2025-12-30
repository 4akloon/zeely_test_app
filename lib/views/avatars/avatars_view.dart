import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'notifier/avatars_notifier.dart';
import 'widgets/avatars_app_bar.dart';
import 'widgets/avatars_content.dart';
import 'widgets/avatars_filter.dart';

class AvatarsView extends StatelessWidget {
  const AvatarsView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AvatarsNotifier>(
      create: (context) => AvatarsNotifier(),
      child: Builder(
        builder: (context) {
          final notifier = context.read<AvatarsNotifier>();
          return ValueListenableProvider<AvatarsState>.value(
            value: notifier,
            child: const Scaffold(
              body: CustomScrollView(
                slivers: [
                  AvatarsAppBar(),
                  AvatarsFilter(),
                  AvatarsContent(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
