import 'package:flutter/material.dart';

class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.brightness,
    required this.primary,
    required this.background,
    required this.grayLight,
    required this.grayMid,
    required this.onCard,
  });

  factory AppColors.of(BuildContext context) =>
      Theme.of(context).extension<AppColors>()!;

  final Brightness brightness;
  final Color primary;
  final Color background;
  final Color grayLight;
  final Color grayMid;
  final Color onCard;

  @override
  ThemeExtension<AppColors> copyWith({
    Brightness? brightness,
    Color? primary,
    Color? background,
    Color? grayLight,
    Color? grayMid,
    Color? onCard,
  }) => AppColors(
    brightness: brightness ?? this.brightness,
    primary: primary ?? this.primary,
    background: background ?? this.background,
    grayLight: grayLight ?? this.grayLight,
    grayMid: grayMid ?? this.grayMid,
    onCard: onCard ?? this.onCard,
  );

  @override
  ThemeExtension<AppColors> lerp(
    covariant AppColors? other,
    double t,
  ) => AppColors(
    brightness: brightness,
    primary: Color.lerp(primary, other?.primary, t) ?? primary,
    background: Color.lerp(background, other?.background, t) ?? background,
    grayLight: Color.lerp(grayLight, other?.grayLight, t) ?? grayLight,
    grayMid: Color.lerp(grayMid, other?.grayMid, t) ?? grayMid,
    onCard: Color.lerp(onCard, other?.onCard, t) ?? onCard,
  );
}
