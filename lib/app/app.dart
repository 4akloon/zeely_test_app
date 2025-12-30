import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import '../generated/i18n/strings.g.dart';
import '../router/router.dart';
import '../themes/dark/dark_theme.dart';
import '../themes/light/light_theme.dart';
import '../themes/theme_notifier.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return TranslationProvider(
      child: ChangeNotifierProvider(
        create: (context) => ThemeNotifier(),
        child: Builder(
          builder: (context) {
            final themeNotifier = context.read<ThemeNotifier>();
            return ValueListenableProvider<ThemeMode>.value(
              value: themeNotifier,
              child: ValueListenableBuilder<ThemeMode>(
                valueListenable: themeNotifier,
                builder: (context, themeMode, child) {
                  return MaterialApp.router(
                    routerConfig: router,
                    themeMode: themeMode,
                    theme: lightTheme,
                    darkTheme: darkTheme,
                    locale: TranslationProvider.of(context).flutterLocale,
                    supportedLocales: AppLocaleUtils.supportedLocales,
                    localizationsDelegates:
                        GlobalMaterialLocalizations.delegates,
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
