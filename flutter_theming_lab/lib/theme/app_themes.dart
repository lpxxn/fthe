import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_spacing.dart';

/// Central light/dark [ThemeData] for the lab.
///
/// - [FlexThemeData] supplies a coherent Material 3 baseline (colors + many sub-themes).
/// - When [dynamicScheme] is non-null (from `dynamic_color`'s builder on supported platforms), it **replaces** [ColorScheme] while keeping component tuning below.
/// - [GoogleFonts.sourceSans3TextTheme] maps typography; [TextTheme.apply] ties body/display colors to [ColorScheme.onSurface].
/// - [AppSpacing] is attached through [ThemeData.extensions].
///
/// Lessons: `docs/LEARNING.md#phase03`, `#phase04`, `#phase06`, `#phase10`.
class AppThemes {
  static ThemeData light(ColorScheme? dynamicScheme) {
    final ThemeData base = FlexThemeData.light(
      scheme: FlexScheme.materialBaseline,
      useMaterial3: true,
      subThemesData: const FlexSubThemesData(
        alignedDropdown: true,
        inputDecoratorRadius: 12,
        filledButtonRadius: 14,
      ),
    );
    final ColorScheme scheme = dynamicScheme ?? base.colorScheme;
    final TextTheme text = GoogleFonts.sourceSans3TextTheme(
      base.textTheme.apply(
        bodyColor: scheme.onSurface,
        displayColor: scheme.onSurface,
      ),
    );
    return base.copyWith(
      colorScheme: scheme,
      textTheme: text,
      extensions: <ThemeExtension<dynamic>>[
        AppSpacing.fromScheme(scheme, Brightness.light),
      ],
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  static ThemeData dark(ColorScheme? dynamicScheme) {
    final ThemeData base = FlexThemeData.dark(
      scheme: FlexScheme.materialBaseline,
      useMaterial3: true,
      subThemesData: const FlexSubThemesData(
        alignedDropdown: true,
        inputDecoratorRadius: 12,
        filledButtonRadius: 14,
      ),
    );
    final ColorScheme scheme = dynamicScheme ?? base.colorScheme;
    final TextTheme text = GoogleFonts.sourceSans3TextTheme(
      base.textTheme.apply(
        bodyColor: scheme.onSurface,
        displayColor: scheme.onSurface,
      ),
    );
    return base.copyWith(
      colorScheme: scheme,
      textTheme: text,
      extensions: <ThemeExtension<dynamic>>[
        AppSpacing.fromScheme(scheme, Brightness.dark),
      ],
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
