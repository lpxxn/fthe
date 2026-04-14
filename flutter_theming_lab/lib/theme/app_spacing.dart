import 'package:flutter/material.dart';

/// Product design tokens that **do not** belong on Material [ColorScheme] (e.g. success/warning, shared radii, page padding).
///
/// Registered on [ThemeData.extensions] in `AppThemes`. Read via `Theme.of(context).extension<AppSpacing>()` or [AppSpacingX.appSpacing].
/// Prefer standard `ColorScheme` roles first; use [ThemeExtension] only for extras.
///
/// Full lesson: `docs/LEARNING.md#phase07`.
@immutable
class AppSpacing extends ThemeExtension<AppSpacing> {
  const AppSpacing({
    required this.radiusLg,
    required this.pagePadding,
    required this.success,
    required this.warning,
  });

  final double radiusLg;
  final EdgeInsets pagePadding;
  final Color success;
  final Color warning;

  static AppSpacing fromScheme(ColorScheme scheme, Brightness brightness) {
    final bool dark = brightness == Brightness.dark;
    return AppSpacing(
      radiusLg: 16,
      pagePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      success: dark ? const Color(0xFF81C784) : const Color(0xFF2E7D32),
      warning: dark ? const Color(0xFFFFD54F) : const Color(0xFFF9A825),
    );
  }

  @override
  AppSpacing copyWith({
    double? radiusLg,
    EdgeInsets? pagePadding,
    Color? success,
    Color? warning,
  }) {
    return AppSpacing(
      radiusLg: radiusLg ?? this.radiusLg,
      pagePadding: pagePadding ?? this.pagePadding,
      success: success ?? this.success,
      warning: warning ?? this.warning,
    );
  }

  @override
  ThemeExtension<AppSpacing> lerp(ThemeExtension<AppSpacing>? other, double t) {
    if (other is! AppSpacing) return this;
    return AppSpacing(
      radiusLg: radiusLg + (other.radiusLg - radiusLg) * t,
      pagePadding: EdgeInsets.lerp(pagePadding, other.pagePadding, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
    );
  }
}

extension AppSpacingX on BuildContext {
  AppSpacing get appSpacing =>
      Theme.of(this).extension<AppSpacing>() ??
      AppSpacing.fromScheme(
        Theme.of(this).colorScheme,
        Theme.of(this).brightness,
      );
}
