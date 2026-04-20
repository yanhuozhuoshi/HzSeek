import 'package:flutter/material.dart';

@immutable
class CustomColors extends ThemeExtension<CustomColors> {
  final Color glassOverlay;
  final Color glassBackground;
  final Color primaryColor;
  final Color accentColor;
  final Color textPrimary;
  final Color textSecondary;
  final Color iconColor;
  final Color scaffoldBackground;
  final double blurSigma;

  const CustomColors({
    required this.glassOverlay,
    required this.glassBackground,
    required this.primaryColor,
    required this.accentColor,
    required this.textPrimary,
    required this.textSecondary,
    required this.iconColor,
    required this.scaffoldBackground,
    this.blurSigma = 5.0,
  });

  @override
  CustomColors copyWith({
    Color? glassOverlay,
    Color? glassBackground,
    Color? primaryColor,
    Color? accentColor,
    Color? textPrimary,
    Color? textSecondary,
    Color? iconColor,
    Color? scaffoldBackground,
    double? blurSigma,
  }) {
    return CustomColors(
      glassOverlay: glassOverlay ?? this.glassOverlay,
      glassBackground: glassBackground ?? this.glassBackground,
      primaryColor: primaryColor ?? this.primaryColor,
      accentColor: accentColor ?? this.accentColor,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      iconColor: iconColor ?? this.iconColor,
      scaffoldBackground: scaffoldBackground ?? this.scaffoldBackground,
      blurSigma: blurSigma ?? this.blurSigma,
    );
  }

  @override
  CustomColors lerp(covariant CustomColors? other, double t) {
    if (other == null) return this;
    return CustomColors(
      glassOverlay: Color.lerp(glassOverlay, other.glassOverlay, t)!,
      glassBackground: Color.lerp(glassBackground, other.glassBackground, t)!,
      primaryColor: Color.lerp(primaryColor, other.primaryColor, t)!,
      accentColor: Color.lerp(accentColor, other.accentColor, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      iconColor: Color.lerp(iconColor, other.iconColor, t)!,
      scaffoldBackground: Color.lerp(scaffoldBackground, other.scaffoldBackground, t)!,
      blurSigma: blurSigma + (other.blurSigma - blurSigma) * t,
    );
  }
}

enum AppThemePreset { system, light, dark, freshGreen, noblePurple, candyPink, custom }

CustomColors _greenColors() => const CustomColors(
      glassOverlay: Color(0xB3E8F5E9),
      glassBackground: Color(0xFFE8F5E9),
      primaryColor: Color(0xFF81C784),
      accentColor: Color(0xFF4CAF50),
      textPrimary: Color(0xFF1B5E20),
      textSecondary: Color(0xFF2E7D32),
      iconColor: Color(0xFF388E3C),
      scaffoldBackground: Color(0xFFE8F5E9),
    );

CustomColors _purpleColors() => const CustomColors(
      glassOverlay: Color(0xB3F3E5F5),
      glassBackground: Color(0xFFF3E5F5),
      primaryColor: Color(0xFFBA68C8),
      accentColor: Color(0xFFAB47BC),
      textPrimary: Color(0xFF4A148C),
      textSecondary: Color(0xFF6A1B9A),
      iconColor: Color(0xFF8E24AA),
      scaffoldBackground: Color(0xFFF3E5F5),
    );

CustomColors _pinkColors() => const CustomColors(
      glassOverlay: Color(0xB3FCE4EC),
      glassBackground: Color(0xFFFCE4EC),
      primaryColor: Color(0xFFF48FB1),
      accentColor: Color(0xFFEC407A),
      textPrimary: Color(0xFF880E4F),
      textSecondary: Color(0xFFAD1457),
      iconColor: Color(0xFFD81B60),
      scaffoldBackground: Color(0xFFFCE4EC),
    );

CustomColors _lightColors() => const CustomColors(
      glassOverlay: Color(0xB3F5F5F5),
      glassBackground: Color(0xFFF5F5F5),
      primaryColor: Color(0xFF6750A4),
      accentColor: Color(0xFF5F42B3),
      textPrimary: Color(0xFF1C1B1F),
      textSecondary: Color(0xFF49454F),
      iconColor: Color(0xFF6750A4),
      scaffoldBackground: Color(0xFFFFFBFE),
    );

CustomColors _darkColors() => const CustomColors(
      glassOverlay: Color(0x801C1B1F),
      glassBackground: Color(0xFF1C1B1F),
      primaryColor: Color(0xFFD0BCFF),
      accentColor: Color(0xFFEADDFF),
      textPrimary: Color(0xFFE6E1E5),
      textSecondary: Color(0xFFCAC4D0),
      iconColor: Color(0xFFD0BCFF),
      scaffoldBackground: Color(0xFF1C1B1F),
    );

CustomColors generateCustomColors(Color primary) {
  final hsl = HSLColor.fromColor(primary);
  final bg = HSLColor.fromAHSL(1.0, hsl.hue, (hsl.saturation * 0.7).clamp(0.0, 1.0), 0.92.clamp(0.0, 1.0)).toColor();
  final accent = HSLColor.fromAHSL(1.0, hsl.hue, (hsl.saturation * 1.1).clamp(0.0, 1.0), (hsl.lightness * 0.8).clamp(0.0, 1.0)).toColor();
  final textP = HSLColor.fromAHSL(1.0, hsl.hue, (hsl.saturation * 0.8).clamp(0.0, 1.0), 0.15.clamp(0.0, 1.0)).toColor();
  final textS = HSLColor.fromAHSL(1.0, hsl.hue, (hsl.saturation * 0.7).clamp(0.0, 1.0), 0.25.clamp(0.0, 1.0)).toColor();
  final icon = HSLColor.fromAHSL(1.0, hsl.hue, (hsl.saturation * 0.9).clamp(0.0, 1.0), 0.35.clamp(0.0, 1.0)).toColor();
  final overlay = Color.alphaBlend(const Color(0x4DFFFFFF), bg);

  return CustomColors(
    glassOverlay: overlay,
    glassBackground: bg,
    primaryColor: primary,
    accentColor: accent,
    textPrimary: textP,
    textSecondary: textS,
    iconColor: icon,
    scaffoldBackground: bg,
  );
}

CustomColors getCustomColorsForPreset(AppThemePreset preset, {Color? customPrimary}) {
  switch (preset) {
    case AppThemePreset.system:
    case AppThemePreset.light:
      return _lightColors();
    case AppThemePreset.dark:
      return _darkColors();
    case AppThemePreset.freshGreen:
      return _greenColors();
    case AppThemePreset.noblePurple:
      return _purpleColors();
    case AppThemePreset.candyPink:
      return _pinkColors();
    case AppThemePreset.custom:
      return generateCustomColors(customPrimary ?? const Color(0xFFBA68C8));
  }
}

ThemeData buildTheme(AppThemePreset preset, {Color? customPrimary}) {
  final colors = getCustomColorsForPreset(preset, customPrimary: customPrimary);
  final isDark = preset == AppThemePreset.dark;

  return ThemeData(
    useMaterial3: true,
    brightness: isDark ? Brightness.dark : Brightness.light,
    scaffoldBackgroundColor: colors.scaffoldBackground,
    colorSchemeSeed: colors.primaryColor,
    extensions: [colors],
    appBarTheme: AppBarTheme(
      backgroundColor: colors.glassOverlay,
      foregroundColor: colors.textPrimary,
      elevation: 0,
      centerTitle: true,
    ),
    cardTheme: CardThemeData(
      color: colors.glassOverlay,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.2), width: 1),
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: colors.glassOverlay,
      selectedItemColor: colors.accentColor,
      unselectedItemColor: colors.textSecondary,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: colors.glassOverlay,
      indicatorColor: colors.accentColor.withValues(alpha: 0.2),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: colors.glassOverlay,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: colors.glassOverlay,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: colors.accentColor,
      foregroundColor: Colors.white,
    ),
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: colors.textPrimary),
      bodyMedium: TextStyle(color: colors.textPrimary),
      bodySmall: TextStyle(color: colors.textSecondary),
      titleLarge: TextStyle(color: colors.textPrimary),
      titleMedium: TextStyle(color: colors.textPrimary),
      titleSmall: TextStyle(color: colors.textPrimary),
    ),
    iconTheme: IconThemeData(color: colors.iconColor),
  );
}
