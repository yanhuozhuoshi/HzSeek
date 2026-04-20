import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_themes.dart';

enum AppLanguage { zh, en }

class SettingsState {
  final AppThemePreset themePreset;
  final bool vibrationEnabled;
  final double referenceA4;
  final bool autoDetect;
  final AppLanguage language;
  final Color customPrimaryColor;

  const SettingsState({
    this.themePreset = AppThemePreset.noblePurple,
    this.vibrationEnabled = true,
    this.referenceA4 = 440.0,
    this.autoDetect = false,
    this.language = AppLanguage.zh,
    this.customPrimaryColor = const Color(0xFFBA68C8),
  });

  Locale get locale {
    switch (language) {
      case AppLanguage.zh:
        return const Locale('zh');
      case AppLanguage.en:
        return const Locale('en');
    }
  }

  SettingsState copyWith({
    AppThemePreset? themePreset,
    bool? vibrationEnabled,
    double? referenceA4,
    bool? autoDetect,
    AppLanguage? language,
    Color? customPrimaryColor,
  }) {
    return SettingsState(
      themePreset: themePreset ?? this.themePreset,
      vibrationEnabled: vibrationEnabled ?? this.vibrationEnabled,
      referenceA4: referenceA4 ?? this.referenceA4,
      autoDetect: autoDetect ?? this.autoDetect,
      language: language ?? this.language,
      customPrimaryColor: customPrimaryColor ?? this.customPrimaryColor,
    );
  }
}

class SettingsNotifier extends Notifier<SettingsState> {
  static const String _keyThemePreset = 'theme_preset';
  static const String _keyVibration = 'vibration_enabled';
  static const String _keyReferenceA4 = 'reference_a4';
  static const String _keyAutoDetect = 'auto_detect';
  static const String _keyLanguage = 'app_language';
  static const String _keyCustomPrimary = 'custom_primary_color';

  @override
  SettingsState build() {
    _loadSettings();
    return const SettingsState();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final themeIndex = prefs.getInt(_keyThemePreset) ?? AppThemePreset.noblePurple.index;
    final vibration = prefs.getBool(_keyVibration) ?? true;
    final refA4 = prefs.getDouble(_keyReferenceA4) ?? 440.0;
    final autoDetect = prefs.getBool(_keyAutoDetect) ?? false;
    final langIndex = prefs.getInt(_keyLanguage) ?? 0;
    final customPrimaryValue = prefs.getInt(_keyCustomPrimary);

    state = SettingsState(
      themePreset: AppThemePreset.values[themeIndex.clamp(0, AppThemePreset.values.length - 1)],
      vibrationEnabled: vibration,
      referenceA4: refA4,
      autoDetect: autoDetect,
      language: AppLanguage.values[langIndex.clamp(0, AppLanguage.values.length - 1)],
      customPrimaryColor: customPrimaryValue != null ? Color(customPrimaryValue) : const Color(0xFFBA68C8),
    );
  }

  Future<void> setThemePreset(AppThemePreset preset) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyThemePreset, preset.index);
    state = state.copyWith(themePreset: preset);
  }

  Future<void> setCustomPrimaryColor(Color color) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyCustomPrimary, color.toARGB32());
    state = state.copyWith(customPrimaryColor: color, themePreset: AppThemePreset.custom);
  }

  Future<void> setVibrationEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyVibration, enabled);
    state = state.copyWith(vibrationEnabled: enabled);
  }

  Future<void> setReferenceA4(double a4) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_keyReferenceA4, a4);
    state = state.copyWith(referenceA4: a4);
  }

  Future<void> setAutoDetect(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyAutoDetect, enabled);
    state = state.copyWith(autoDetect: enabled);
  }

  Future<void> setLanguage(AppLanguage lang) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyLanguage, lang.index);
    state = state.copyWith(language: lang);
  }
}

final settingsProvider = NotifierProvider<SettingsNotifier, SettingsState>(() {
  return SettingsNotifier();
});
