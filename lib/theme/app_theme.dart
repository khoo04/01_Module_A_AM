import 'package:flutter/material.dart';

/*

{
  "light": {
    "primary": "#2E56B8",
    "primaryVariant": "#1E3E8E",
    "secondary": "#18A0FB",
    "background": "#FFFFFF",
    "surface": "#FFFFFF",
    "onPrimary": "#FFFFFF",
    "onBackground": "#0E1222",
    "onSurface": "#0E1222",
    "accentGold": "#C9A227",
    "accentSilver": "#9DA3AE",
    "accentBronze": "#AD6B2F"
  },
  "dark": {
    "primary": "#5B7CF0",
    "primaryVariant": "#3C54B8",
    "secondary": "#4CB2FF",
    "background": "#0B0F1D",
    "surface": "#12172A",
    "onPrimary": "#FFFFFF",
    "onBackground": "#EAEFFB",
    "onSurface": "#EAEFFB",
    "accentGold": "#D9B43B",
    "accentSilver": "#AAB2BD",
    "accentBronze": "#BF7A39"
  }
}

*/
class AppTheme {
  static final light = ThemeData(
    fontFamily: "Montserrat",
    scaffoldBackgroundColor: Colors.white,
    colorScheme: const ColorScheme.light(
      onPrimaryFixedVariant: Color(0xff1e3e8e),
      primary: Color(0xFF2E56B8),
      secondary: Color(0xFF18A0FB),
      surface: Color.fromARGB(255, 237, 237, 237),
      onPrimary: Color(0xFFFFFFFF),
      onSurface: Color(0xFF0E1222),
    ),
  );

  static final dark = ThemeData(
    fontFamily: "Montserrat",
    scaffoldBackgroundColor: const Color.fromARGB(255, 60, 60, 60),
    colorScheme: const ColorScheme.dark(
      onPrimaryFixedVariant: Color(0xff3C54B8),
      primary: Color(0xFF5B7CF0),
      secondary: Color(0xFF4CB2FF),
      surface: Color(0xFF12172A),
      onPrimary: Color(0xFFFFFFFF),
      onSurface: Color(0xFFEAEFFB),
    ),
  );
}
