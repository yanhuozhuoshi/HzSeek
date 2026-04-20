import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/settings_provider.dart';
import '../theme/app_themes.dart';
import '../widgets/glassmorphic_container.dart';
import '../l10n/app_localizations.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = S.of(context)!;
    final state = ref.watch(settingsProvider);
    final colors = Theme.of(context).extension<CustomColors>()!;

    return Scaffold(
      backgroundColor: colors.scaffoldBackground,
      appBar: AppBar(
        title: Text(s.navSettings),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionTitle(context, s.themeSettings, colors),
          const SizedBox(height: 8),
          GlassMorphicContainer(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildThemeGrid(context, s, state, colors, ref),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildSectionTitle(context, s.tunerSettings, colors),
          const SizedBox(height: 8),
          GlassMorphicContainer(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                SwitchListTile(
                  title: Text(s.settingsVibration),
                  subtitle: Text(s.settingsVibrationDesc),
                  value: state.vibrationEnabled,
                  activeColor: colors.accentColor,
                  onChanged: (v) => ref.read(settingsProvider.notifier).setVibrationEnabled(v),
                ),
                Divider(color: colors.textSecondary.withValues(alpha: 0.1)),
                ListTile(
                  title: Text(s.settingsAutoDetect),
                  subtitle: Text(s.settingsAutoDetectDesc),
                  trailing: Switch(
                    value: state.autoDetect,
                    activeColor: colors.accentColor,
                    onChanged: (v) => ref.read(settingsProvider.notifier).setAutoDetect(v),
                  ),
                  onTap: () => ref.read(settingsProvider.notifier).setAutoDetect(!state.autoDetect),
                ),
                Divider(color: colors.textSecondary.withValues(alpha: 0.1)),
                ListTile(
                  title: Text(s.settingsReferenceA4),
                  subtitle: Text('${state.referenceA4.toStringAsFixed(1)} Hz'),
                  onTap: () => _showA4Picker(context, s, state, ref, colors),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildSectionTitle(context, s.languageSettings, colors),
          const SizedBox(height: 8),
          GlassMorphicContainer(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                RadioListTile<AppLanguage>(
                  title: Text('简体中文'),
                  value: AppLanguage.zh,
                  groupValue: state.language,
                  activeColor: colors.accentColor,
                  onChanged: (v) {
                    if (v != null) ref.read(settingsProvider.notifier).setLanguage(v);
                  },
                ),
                RadioListTile<AppLanguage>(
                  title: Text('English'),
                  value: AppLanguage.en,
                  groupValue: state.language,
                  activeColor: colors.accentColor,
                  onChanged: (v) {
                    if (v != null) ref.read(settingsProvider.notifier).setLanguage(v);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title, CustomColors colors) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 4),
      child: Text(title, style: TextStyle(fontSize: 13, color: colors.textSecondary, fontWeight: FontWeight.w600)),
    );
  }

  Widget _buildThemeGrid(BuildContext context, S s, SettingsState state, CustomColors colors, WidgetRef ref) {
    final presets = [
      (AppThemePreset.light, Colors.grey.shade300, s.themeLight),
      (AppThemePreset.dark, const Color(0xFF2C2C3E), s.themeDark),
      (AppThemePreset.freshGreen, const Color(0xFF81C784), s.themeFreshGreen),
      (AppThemePreset.noblePurple, const Color(0xFFBA68C8), s.themeNoblePurple),
      (AppThemePreset.candyPink, const Color(0xFFF48FB1), s.themeCandyPink),
      (AppThemePreset.custom, state.customPrimaryColor, s.themeCustom),
    ];

    return Wrap(
      spacing: 10,
      runSpacing: 12,
      children: presets.map((p) {
        final isSelected = state.themePreset == p.$1;
        return GestureDetector(
          onTap: () async {
            if (p.$1 == AppThemePreset.custom) {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CustomThemePage()),
              );
            } else {
              await ref.read(settingsProvider.notifier).setThemePreset(p.$1);
            }
          },
          child: Container(
            width: (MediaQuery.of(context).size.width - 48) / 3 - 14,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
            decoration: BoxDecoration(
              color: isSelected ? p.$2.withValues(alpha: 0.25) : colors.glassOverlay,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? p.$2 : colors.primaryColor.withValues(alpha: 0.15),
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: p.$2,
                    border: isSelected ? Border.all(color: p.$2, width: 2) : null,
                    boxShadow: [BoxShadow(color: p.$2.withValues(alpha: 0.3), blurRadius: 6)],
                  ),
                ),
                const SizedBox(height: 6),
                Text(p.$3, style: TextStyle(fontSize: 11, color: colors.textPrimary, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  void _showA4Picker(BuildContext context, S s, SettingsState state, WidgetRef ref, CustomColors colors) {
    showModalBottomSheet(
      context: context,
      backgroundColor: colors.glassOverlay,
      builder: (ctx) => Consumer(
        builder: (context, ref, _) {
          final currentState = ref.watch(settingsProvider);
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(s.selectA4Freq, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: colors.textPrimary)),
                  const SizedBox(height: 20),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Text('430 Hz', style: TextStyle(color: colors.textSecondary)),
                    Expanded(child: Slider(value: currentState.referenceA4, min: 430, max: 450, divisions: 40, label: '${currentState.referenceA4.toStringAsFixed(1)}', activeColor: colors.accentColor, inactiveColor: colors.textSecondary.withValues(alpha: 0.2), onChanged: (v) { ref.read(settingsProvider.notifier).setReferenceA4(v); })),
                    Text('450 Hz', style: TextStyle(color: colors.textSecondary)),
                  ]),
                  Center(child: Text('${currentState.referenceA4.toStringAsFixed(1)} Hz', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: colors.accentColor))),
                  const SizedBox(height: 16),
                  FilledButton(onPressed: () => Navigator.pop(ctx), child: Text(s.confirm, style: const TextStyle(fontWeight: FontWeight.bold))),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class CustomThemePage extends ConsumerStatefulWidget {
  const CustomThemePage({super.key});

  @override
  ConsumerState<CustomThemePage> createState() => _CustomThemePageState();
}

class _CustomThemePageState extends ConsumerState<CustomThemePage> {
  Color _selectedColor = const Color(0xFFBA68C8);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() => _selectedColor = ref.read(settingsProvider).customPrimaryColor);
    });
  }

  Future<void> _applyAndSave() async {
    await ref.read(settingsProvider.notifier).setCustomPrimaryColor(_selectedColor);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context)!;
    final colors = Theme.of(context).extension<CustomColors>()!;
    final previewColors = generateCustomColors(_selectedColor);

    return Scaffold(
      backgroundColor: colors.scaffoldBackground,
      appBar: AppBar(title: Text(s.customThemeTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GlassMorphicContainer(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(s.customThemePickPrimary, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: colors.textPrimary)),
              const SizedBox(height: 16),
              _buildColorSliderRow(colors, 'H', 0.0, 360.0, HSLColor.fromColor(_selectedColor).hue, (v) { final hsl = HSLColor.fromColor(_selectedColor); setState(() => _selectedColor = hsl.withHue(v.clamp(0.0, 360.0)).toColor()); }),
              const SizedBox(height: 12),
              _buildColorSliderRow(colors, 'S', 0.0, 1.0, HSLColor.fromColor(_selectedColor).saturation, (v) { final hsl = HSLColor.fromColor(_selectedColor); setState(() => _selectedColor = hsl.withSaturation(v.clamp(0.0, 1.0)).toColor()); }),
              const SizedBox(height: 12),
              _buildColorSliderRow(colors, 'L', 0.0, 1.0, HSLColor.fromColor(_selectedColor).lightness, (v) { final hsl = HSLColor.fromColor(_selectedColor); setState(() => _selectedColor = hsl.withLightness(v.clamp(0.0, 1.0)).toColor()); }),
              const SizedBox(height: 16),
              Center(child: Container(width: 80, height: 80, decoration: BoxDecoration(shape: BoxShape.circle, color: _selectedColor, boxShadow: [BoxShadow(color: _selectedColor.withValues(alpha: 0.35), blurRadius: 16)]))),
            ])),
            const SizedBox(height: 20),
            _buildSectionTitle(s.previewEffect, colors),
            const SizedBox(height: 8),
            GlassMorphicContainer(padding: const EdgeInsets.all(20), overlayColor: previewColors.glassOverlay, child: Column(children: [
              _previewRow(s.previewBg, previewColors.scaffoldBackground),
              const SizedBox(height: 8),
              _previewRow(s.previewPrimary, previewColors.primaryColor),
              const SizedBox(height: 8),
              _previewRow(s.previewAccent, previewColors.accentColor),
              const SizedBox(height: 8),
              _previewRow(s.previewText, previewColors.textPrimary),
              const SizedBox(height: 8),
              _previewRow(s.previewGlass, previewColors.glassOverlay),
            ])),
            const SizedBox(height: 24),
            SizedBox(width: double.infinity, height: 50, child: FilledButton.icon(icon: Icon(Icons.check_circle_outline, color: Colors.white), onPressed: _applyAndSave, label: Text(s.applyCustomTheme, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)), style: FilledButton.styleFrom(backgroundColor: previewColors.accentColor))),
          ],
        ),
      ),
    );
  }

  Widget _buildColorSliderRow(CustomColors colors, String label, double min, double max, double value, ValueChanged<double> onChanged) {
    return Row(children: [
      SizedBox(width: 30, child: Text(label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: colors.textSecondary))),
      Expanded(child: Slider(value: value, min: min, max: max, activeColor: _selectedColor, inactiveColor: colors.textSecondary.withValues(alpha: 0.15), onChanged: onChanged)),
      SizedBox(width: 45, child: Text(value.toStringAsFixed(2), style: TextStyle(fontSize: 12, color: colors.textSecondary))),
    ]);
  }

  Widget _buildSectionTitle(String title, CustomColors colors) {
    return Padding(padding: const EdgeInsets.only(left: 8, bottom: 4), child: Text(title, style: TextStyle(fontSize: 13, color: colors.textSecondary, fontWeight: FontWeight.w600)));
  }

  Widget _previewRow(String label, Color color) {
    return Row(children: [
      Container(width: 36, height: 24, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.white.withValues(alpha: 0.2)))),
      const SizedBox(width: 12),
      Expanded(child: Text(label, style: const TextStyle(fontSize: 14))),
    ]);
  }
}
