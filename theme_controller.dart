import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:google_fonts/google_fonts.dart';

class DesignTokens {
  final Color primary;
  final Color surface;
  final Color backgroundLight;
  final Color backgroundDark;
  final Color text;
  final double radiusLg;
  final double radiusMd;
  final double radiusSm;

  DesignTokens({
    required this.primary,
    required this.surface,
    required this.backgroundLight,
    required this.backgroundDark,
    required this.text,
    required this.radiusLg,
    required this.radiusMd,
    required this.radiusSm,
  });

  factory DesignTokens.fromJson(Map<String, dynamic> j) {
    Color parseColor(String hex) => Color(int.parse(hex.replaceFirst('#', '0xFF')));
    return DesignTokens(
      primary: parseColor(j['color']['primary'] as String),
      surface: parseColor(j['color']['surface'] as String),
      backgroundLight: parseColor(j['color']['backgroundLight'] as String),
      backgroundDark: parseColor(j['color']['backgroundDark'] as String),
      text: parseColor(j['color']['text'] as String),
      radiusLg: (j['radius']['lg'] as num).toDouble(),
      radiusMd: (j['radius']['md'] as num).toDouble(),
      radiusSm: (j['radius']['sm'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
    "color": {
      "primary": "#${primary.value.toRadixString(16).padLeft(8, '0').substring(2)}",
      "surface": "#${surface.value.toRadixString(16).padLeft(8, '0').substring(2)}",
      "backgroundLight": "#${backgroundLight.value.toRadixString(16).padLeft(8, '0').substring(2)}",
      "backgroundDark": "#${backgroundDark.value.toRadixString(16).padLeft(8, '0').substring(2)}",
      "text": "#${text.value.toRadixString(16).padLeft(8, '0').substring(2)}",
    },
    "radius": {"lg": radiusLg, "md": radiusMd, "sm": radiusSm},
  };
}

class ThemeController extends ChangeNotifier {
  late ThemeData _light;
  late ThemeData _dark;
  DesignTokens? _tokens;

  ThemeData get light => _light;
  ThemeData get dark => _dark;
  DesignTokens? get tokens => _tokens;

  ThemeController() {
    _light = _buildTheme(Brightness.light, null);
    _dark  = _buildTheme(Brightness.dark, null);
  }

  Future<void> loadTokensFromAssets([String path = 'assets/tokens.json']) async {
    try {
      final raw = await rootBundle.loadString(path);
      final map = json.decode(raw) as Map<String, dynamic>;
      _tokens = DesignTokens.fromJson(map);
      _light = _buildTheme(Brightness.light, _tokens);
      _dark  = _buildTheme(Brightness.dark, _tokens);
      notifyListeners();
    } catch (e) {
      // Keep defaults if parsing fails
      debugPrint('Failed to load tokens.json: $e');
    }
  }

  ThemeData _buildTheme(Brightness b, DesignTokens? t) {
    final seed = t?.primary ?? const Color(0xFF3A7AFE);
    final colorScheme = ColorScheme.fromSeed(seedColor: seed, brightness: b).copyWith(
      surface: t?.surface,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      textTheme: GoogleFonts.tajawalTextTheme().apply(
        bodyColor: t?.text,
        displayColor: t?.text,
      ),
      scaffoldBackgroundColor: b == Brightness.light
          ? (t?.backgroundLight ?? const Color(0xFFF8F8F8))
          : (t?.backgroundDark  ?? const Color(0xFF101010)),
    );
  }
}