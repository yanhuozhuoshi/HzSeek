import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/tuning_preset.dart';

class CustomTuningState {
  final List<TuningPreset> customPresets;

  const CustomTuningState({this.customPresets = const []});

  CustomTuningState copyWith({List<TuningPreset>? customPresets}) {
    return CustomTuningState(customPresets: customPresets ?? this.customPresets);
  }
}

class CustomTuningNotifier extends Notifier<CustomTuningState> {
  static const String _keyCustomPresets = 'custom_tuning_presets';

  @override
  CustomTuningState build() {
    _loadPresets();
    return const CustomTuningState();
  }

  Future<void> _loadPresets() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(_keyCustomPresets);
    if (jsonStr == null) return;

    try {
      final List<dynamic> jsonList = jsonDecode(jsonStr);
      final presets = <TuningPreset>[];
      for (final j in jsonList) {
        final map = j as Map<String, dynamic>;
        final strings = (map['strings'] as List).map((s) {
          final sm = s as Map<String, dynamic>;
          return GuitarString(
            index: sm['index'] as int,
            nameKey: sm['nameKey'] as String,
            note: sm['note'] as String,
            frequency: (sm['frequency'] as num).toDouble(),
          );
        }).toList();
        presets.add(TuningPreset(
          id: map['id'] as String,
          nameKey: map['nameKey'] as String,
          instrumentType: InstrumentType.values[map['instrumentType'] as int? ?? 0],
          strings: strings,
        ));
      }
      state = state.copyWith(customPresets: presets);
    } catch (_) {}
  }

  Future<void> addPreset(TuningPreset preset) async {
    final updated = [...state.customPresets, preset];
    state = state.copyWith(customPresets: updated);
    await _savePresets();
  }

  Future<void> deletePreset(String id) async {
    final updated = state.customPresets.where((p) => p.id != id).toList();
    state = state.copyWith(customPresets: updated);
    await _savePresets();
  }

  Future<void> _savePresets() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = state.customPresets.map((p) {
      return {
        'id': p.id,
        'nameKey': p.nameKey,
        'instrumentType': p.instrumentType.index,
        'strings': p.strings.map((s) => {
          'index': s.index,
          'nameKey': s.nameKey,
          'note': s.note,
          'frequency': s.frequency,
        }).toList(),
      };
    }).toList();
    await prefs.setString(_keyCustomPresets, jsonEncode(jsonList));
  }
}

final customTuningProvider = NotifierProvider<CustomTuningNotifier, CustomTuningState>(() {
  return CustomTuningNotifier();
});
