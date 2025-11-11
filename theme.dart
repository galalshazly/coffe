import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../tokens/tokens.dart';

final seedColor = const Color(AppTokens.primary);

ThemeData appTheme(Brightness brightness) {
  final colorScheme = ColorScheme.fromSeed(
    seedColor: seedColor,
    brightness: brightness,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    textTheme: GoogleFonts.tajawalTextTheme(),
    scaffoldBackgroundColor: brightness == Brightness.light
        ? const Color(AppTokens.backgroundLight)
        : const Color(AppTokens.backgroundDark),
  );
}