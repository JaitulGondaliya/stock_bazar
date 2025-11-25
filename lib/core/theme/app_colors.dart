import 'package:flutter/material.dart';

class AppPalette {
  // Slate Scale
  static const Color slate50 = Color(0xFFF8FAFC);
  static const Color slate100 = Color(0xFFF1F5F9);
  static const Color slate200 = Color(0xFFE2E8F0);
  static const Color slate400 = Color(0xFF94A3B8);
  static const Color slate500 = Color(0xFF64748B);
  static const Color slate700 = Color(0xFF334155);
  static const Color slate800 = Color(0xFF1E293B);
  static const Color slate900 = Color(0xFF0F172A); // Updated to match spec
  static const Color slate950 = Color(0xFF020617); // Darker for deep background

  // Brand Scale (Blue)
  static const Color blue500 = Color(0xFF3B82F6);
  static const Color blue600 = Color(0xFF2563EB);

  // Success Scale (Green)
  static const Color green500 = Color(0xFF22C55E);
  static const Color green600 = Color(0xFF16A34A);

  // Error Scale (Red)
  static const Color red500 = Color(0xFFEF4444);
  static const Color red600 = Color(0xFFDC2626);

  // Warning Scale (Yellow)
  static const Color yellow500 = Color(0xFFEAB308);
  static const Color yellow600 = Color(0xFFCA8A04);
}

@immutable
class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  final Color primaryBrand;
  final Color success;
  final Color error;
  final Color warning;
  final Color primaryText;
  final Color secondaryText;
  final Color surface;
  final Color background;
  final Color border;

  const AppColorsExtension({
    required this.primaryBrand,
    required this.success,
    required this.error,
    required this.warning,
    required this.primaryText,
    required this.secondaryText,
    required this.surface,
    required this.background,
    required this.border,
  });

  @override
  AppColorsExtension copyWith({
    Color? primaryBrand,
    Color? success,
    Color? error,
    Color? warning,
    Color? primaryText,
    Color? secondaryText,
    Color? surface,
    Color? background,
    Color? border,
  }) {
    return AppColorsExtension(
      primaryBrand: primaryBrand ?? this.primaryBrand,
      success: success ?? this.success,
      error: error ?? this.error,
      warning: warning ?? this.warning,
      primaryText: primaryText ?? this.primaryText,
      secondaryText: secondaryText ?? this.secondaryText,
      surface: surface ?? this.surface,
      background: background ?? this.background,
      border: border ?? this.border,
    );
  }

  @override
  AppColorsExtension lerp(ThemeExtension<AppColorsExtension>? other, double t) {
    if (other is! AppColorsExtension) {
      return this;
    }
    return AppColorsExtension(
      primaryBrand: Color.lerp(primaryBrand, other.primaryBrand, t)!,
      success: Color.lerp(success, other.success, t)!,
      error: Color.lerp(error, other.error, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      primaryText: Color.lerp(primaryText, other.primaryText, t)!,
      secondaryText: Color.lerp(secondaryText, other.secondaryText, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      background: Color.lerp(background, other.background, t)!,
      border: Color.lerp(border, other.border, t)!,
    );
  }
}

extension AppColorsContext on BuildContext {
  AppColorsExtension get colors =>
      Theme.of(this).extension<AppColorsExtension>()!;
}
