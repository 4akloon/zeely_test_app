import 'package:flutter/material.dart';

import '../app_colors.dart';
import '../theme_generator.dart';

final lightTheme = generateTheme(
  colors: _colors,
);

const _colors = AppColors(
  brightness: Brightness.light,
  primary: Colors.black,
  background: Colors.white,
  grayLight: Color(0xFFF2F4F6),
  grayMid: Color(0xFFCAD4DD),
  onCard: Colors.white,
);
