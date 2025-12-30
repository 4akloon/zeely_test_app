import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:zeely_test_app/themes/text_theme.dart';

import '../generated/assets.gen.dart';
import '../generated/fonts.gen.dart';
import 'app_colors.dart';

ThemeData generateTheme({
  required AppColors colors,
}) {
  final colorScheme = ColorScheme.fromSeed(
    seedColor: colors.primary,
    primary: colors.primary,
    brightness: colors.brightness,
    surface: colors.background,
    onSurface: colors.primary,
  );

  return ThemeData(
    extensions: [colors],
    colorScheme: colorScheme,
    textTheme: textTheme,
    fontFamily: FontFamily.italianPlateNo2Expanded,
    brightness: colors.brightness,
    primaryColor: colors.primary,
    hoverColor: colors.primary.withValues(alpha: 0.2),
    splashColor: colors.primary.withValues(alpha: 0.2),
    highlightColor: colors.primary.withValues(alpha: 0.2),
    appBarTheme: AppBarThemeData(
      centerTitle: true,
      backgroundColor: colors.background,
      surfaceTintColor: colors.background,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarBrightness: colors.brightness,
        statusBarIconBrightness: colors.brightness.invert,
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: colors.background.withValues(alpha: 0.1),
        systemNavigationBarIconBrightness: colors.brightness,
      ),
    ),
    actionIconTheme: ActionIconThemeData(
      backButtonIconBuilder:
          (context) => Assets.icons.back.svg(
            height: 24,
            width: 24,
            colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
          ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: ButtonStyle(
        minimumSize: WidgetStateProperty.all(const Size(0, 62)),
        padding: WidgetStateProperty.all(
          const EdgeInsets.symmetric(horizontal: 36),
        ),
        textStyle: WidgetStateProperty.all(textTheme.labelLarge),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: ButtonStyle(
        minimumSize: WidgetStateProperty.all(const Size(0, 62)),
        padding: WidgetStateProperty.all(
          const EdgeInsets.symmetric(horizontal: 36),
        ),
        side: WidgetStateProperty.all(BorderSide(color: colors.grayLight)),
        textStyle: WidgetStateProperty.all(textTheme.labelLarge),
      ),
    ),
  );
}

extension BrightnessInvert on Brightness {
  Brightness get invert => switch (this) {
    Brightness.light => Brightness.dark,
    Brightness.dark => Brightness.light,
  };
}
