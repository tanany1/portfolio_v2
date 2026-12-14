import 'package:flutter/material.dart';

const paper = Color(0xfff8f7f2);
const ink = Color(0xff181916);
const vermilion = Color(0xffff552d);

ThemeData portfolioTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  final bg = dark ? ink : paper;
  final fg = dark ? paper : ink;
  final colors =
      ColorScheme.fromSeed(
        seedColor: vermilion,
        brightness: brightness,
      ).copyWith(
        surface: bg,
        onSurface: fg,
        primary: fg,
        onPrimary: bg,
        secondary: dark ? const Color(0xffff8969) : const Color(0xffb5371b),
        surfaceContainer: dark
            ? const Color(0xff252622)
            : const Color(0xffedece6),
        onSurfaceVariant: dark
            ? const Color(0xffc0c1b9)
            : const Color(0xff595b56),
        outlineVariant: dark
            ? const Color(0xff494a45)
            : const Color(0xffcdcdc6),
      );
  return ThemeData(
    fontFamily: 'DM Sans',
    brightness: brightness,
    colorScheme: colors,
    scaffoldBackgroundColor: bg,
    dividerColor: colors.outlineVariant,
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        textStyle: const TextStyle(
          fontFamily: 'DM Sans',
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
      ),
    ),
    tooltipTheme: const TooltipThemeData(
      waitDuration: Duration(milliseconds: 450),
    ),
  );
}

extension Palette on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;
  bool get dark => colors.brightness == Brightness.dark;
}

TextStyle display(double size) => TextStyle(
  fontFamily: 'Space Grotesk',
  fontWeight: FontWeight.w700,
  fontSize: size,
  height: 1.04,
  letterSpacing: -size * .055,
);

TextStyle body(double size, [Color? color]) => TextStyle(
  fontFamily: 'DM Sans',
  fontSize: size,
  height: 1.45,
  letterSpacing: -.02 * size,
  color: color,
);
