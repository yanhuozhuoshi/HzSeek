import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/metronome_preset.dart';

class MetronomeState {
  final MetronomeTimbre timbre;
  final String selectedPresetId;
  final CustomPattern? activeCustomPattern;
  final List<CustomPattern> customPatterns;

  const MetronomeState({
    this.timbre = MetronomeTimbre.electronic,
    this.selectedPresetId = 'ts44',
    this.activeCustomPattern,
    this.customPatterns = const [],
  });

  List<BeatType> get currentBeatPattern {
    if (activeCustomPattern != null) return activeCustomPattern!.beats;
    final preset = MetronomePreset.presets.firstWhere(
      (p) => p.id == selectedPresetId,
      orElse: () => MetronomePreset.presets[2],
    );
    return preset.beats;
  }

  MetronomeState copyWith({
    MetronomeTimbre? timbre,
    String? selectedPresetId,
    CustomPattern? activeCustomPattern,
    bool clearCustomPattern = false,
    List<CustomPattern>? customPatterns,
  }) {
    return MetronomeState(
      timbre: timbre ?? this.timbre,
      selectedPresetId: selectedPresetId ?? this.selectedPresetId,
      activeCustomPattern: clearCustomPattern ? null : (activeCustomPattern ?? this.activeCustomPattern),
      customPatterns: customPatterns ?? this.customPatterns,
    );
  }
}

class MetronomeNotifier extends Notifier<MetronomeState> {
  static const String _keyTimbre = 'metronome_timbre';
  static const String _keySelectedPreset = 'metronome_selected_preset';
  static const String _keyCustomPatterns = 'metronome_custom_patterns';
  static const int maxCustomPatterns = 10;

  @override
  MetronomeState build() {
    _loadSettings();
    return const MetronomeState();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final timbreIndex = prefs.getInt(_keyTimbre) ?? 0;
    final presetId = prefs.getString(_keySelectedPreset) ?? 'ts44';
    final patternsJson = prefs.getString(_keyCustomPatterns);

    List<CustomPattern> patterns = [];
    if (patternsJson != null) {
      try {
        patterns = CustomPattern.decodeList(patternsJson);
      } catch (_) {}
    }

    state = MetronomeState(
      timbre: MetronomeTimbre.values[timbreIndex.clamp(0, MetronomeTimbre.values.length - 1)],
      selectedPresetId: presetId,
      customPatterns: patterns,
    );
  }

  Future<void> setTimbre(MetronomeTimbre timbre) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyTimbre, timbre.index);
    state = state.copyWith(timbre: timbre);
  }

  Future<void> selectPreset(String presetId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keySelectedPreset, presetId);
    state = state.copyWith(selectedPresetId: presetId, clearCustomPattern: true);
  }

  Future<void> selectCustomPattern(CustomPattern pattern) async {
    state = state.copyWith(activeCustomPattern: pattern);
  }

  Future<void> saveCustomPattern(CustomPattern pattern) async {
    final patterns = [...state.customPatterns];
    final existingIndex = patterns.indexWhere((p) => p.id == pattern.id);
    if (existingIndex >= 0) {
      patterns[existingIndex] = pattern;
    } else {
      if (patterns.length >= maxCustomPatterns) {
        patterns.removeLast();
      }
      patterns.add(pattern);
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyCustomPatterns, CustomPattern.encodeList(patterns));
    state = state.copyWith(customPatterns: patterns, activeCustomPattern: pattern);
  }

  Future<void> deleteCustomPattern(String patternId) async {
    final patterns = [...state.customPatterns]..removeWhere((p) => p.id == patternId);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyCustomPatterns, CustomPattern.encodeList(patterns));

    final wasActive = state.activeCustomPattern?.id == patternId;
    state = state.copyWith(
      customPatterns: patterns,
      clearCustomPattern: wasActive,
    );
  }
}

final metronomeProvider = NotifierProvider<MetronomeNotifier, MetronomeState>(() {
  return MetronomeNotifier();
});
