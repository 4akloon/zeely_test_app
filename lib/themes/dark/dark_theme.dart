import 'package:flutter/material.dart';

import '../app_colors.dart';
import '../theme_generator.dart';

final darkTheme = generateTheme(
  colors: _colors,
);
const _colors = AppColors(
  brightness: Brightness.dark,
  primary: Colors.white,
  background: Colors.black,
  grayLight: Color(0xFF1F1F1F),
  grayMid: Color(0xFF333333),
  onCard: Colors.white,
);
