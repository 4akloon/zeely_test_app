import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zeely_test_app/generated/i18n/strings.g.dart';
import 'package:zeely_test_app/themes/theme_notifier.dart';

class ThemeSelector extends StatelessWidget {
  const ThemeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final themeNotifier = context.read<ThemeNotifier>();
    final mode = context.watch<ThemeMode>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(t.theme.title),
          DropdownButtonFormField(
            initialValue: mode,
            onChanged:
                (value) =>
                    value != null ? themeNotifier.setThemeMode(value) : null,
            items: [
              for (final themeMode in ThemeMode.values)
                DropdownMenuItem(
                  value: themeMode,
                  child: Text(themeMode.title(t)),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

extension on ThemeMode {
  String title(Translations t) => switch (this) {
    ThemeMode.light => t.theme.values.light,
    ThemeMode.dark => t.theme.values.dark,
    ThemeMode.system => t.theme.values.system,
  };
}
