import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/tuning_preset.dart';
import '../services/pitch_detector.dart';

class TunerState {
  final double detectedFrequency;
  final double cents;
  final int selectedStringIndex;
  final TuningPreset preset;
  final InstrumentType instrumentType;
  final double referenceA4;
  final bool vibrationEnabled;
  final bool autoDetect;

  const TunerState({
    this.detectedFrequency = 0.0,
    this.cents = 0.0,
    this.selectedStringIndex = 5,
    this.preset = const TuningPreset(
      id: 'standard',
      nameKey: 'presetStandard',
      instrumentType: InstrumentType.guitar,
      strings: [],
    ),
    this.instrumentType = InstrumentType.guitar,
    this.referenceA4 = 440.0,
    this.vibrationEnabled = true,
    this.autoDetect = false,
  });

  GuitarString? get selectedString {
    if (selectedStringIndex < preset.strings.length) {
      return preset.strings[selectedStringIndex];
    }
    return null;
  }

  double get targetFrequency {
    return selectedString?.frequency ?? 0.0;
  }

  String get noteName {
    return selectedString?.note ?? '--';
  }

  String get stringLabelKey {
    return selectedString?.nameKey ?? '--';
  }

  TunerState copyWith({
    double? detectedFrequency,
    double? cents,
    int? selectedStringIndex,
    TuningPreset? preset,
    InstrumentType? instrumentType,
    double? referenceA4,
    bool? vibrationEnabled,
    bool? autoDetect,
  }) {
    return TunerState(
      detectedFrequency: detectedFrequency ?? this.detectedFrequency,
      cents: cents ?? this.cents,
      selectedStringIndex: selectedStringIndex ?? this.selectedStringIndex,
      preset: preset ?? this.preset,
      instrumentType: instrumentType ?? this.instrumentType,
      referenceA4: referenceA4 ?? this.referenceA4,
      vibrationEnabled: vibrationEnabled ?? this.vibrationEnabled,
      autoDetect: autoDetect ?? this.autoDetect,
    );
  }
}

class TunerNotifier extends Notifier<TunerState> {
  Timer? _autoDetectDebounce;
  int? _lastAutoDetectedIndex;
  DateTime? _lastAutoSwitchTime;

  @override
  TunerState build() {
    ref.onDispose(() {
      _autoDetectDebounce?.cancel();
    });
    return TunerState(preset: TuningPreset.standard());
  }

  void updatePitch(double frequency) {
    if (frequency <= 0) {
      state = state.copyWith(detectedFrequency: 0.0, cents: 0.0);
      return;
    }

    double cents = 0.0;
    if (state.autoDetect) {
      _autoSelectString(frequency);
    }

    final target = state.targetFrequency;
    if (target > 0) {
      cents = PitchDetector.frequencyToCents(frequency, target);
    }

    state = state.copyWith(
      detectedFrequency: frequency,
      cents: cents,
    );
  }

  void _autoSelectString(double frequency) {
    double minCents = double.infinity;
    int bestIndex = state.selectedStringIndex;

    for (int i = 0; i < state.preset.strings.length; i++) {
      final target = state.preset.strings[i].frequency;
      if (target > 0) {
        final c = PitchDetector.frequencyToCents(frequency, target).abs();
        if (c < minCents) {
          minCents = c;
          bestIndex = i;
        }
      }
    }

    if (minCents >= 30) return;

    final now = DateTime.now();
    if (_lastAutoDetectedIndex == bestIndex) {
      if (_lastAutoSwitchTime != null &&
          now.difference(_lastAutoSwitchTime!).inMilliseconds < 300) {
        return;
      }
    }

    _lastAutoDetectedIndex = bestIndex;
    _lastAutoSwitchTime = now;
    state = state.copyWith(selectedStringIndex: bestIndex);
  }

  void selectString(int index) {
    if (index >= 0 && index < state.preset.strings.length) {
      _lastAutoDetectedIndex = index;
      _lastAutoSwitchTime = DateTime.now();
      state = state.copyWith(selectedStringIndex: index);
    }
  }

  void setPreset(TuningPreset preset) {
    state = state.copyWith(
      preset: preset,
      instrumentType: preset.instrumentType,
      selectedStringIndex: preset.strings.length - 1,
    );
  }

  void setInstrumentType(InstrumentType type) {
    final TuningPreset newPreset;
    switch (type) {
      case InstrumentType.guitar:
        newPreset = TuningPreset.standard(a4: state.referenceA4);
        break;
      case InstrumentType.ukulele:
        newPreset = TuningPreset.ukuleleStandard(a4: state.referenceA4);
        break;
    }
    state = state.copyWith(
      instrumentType: type,
      preset: newPreset,
      selectedStringIndex: newPreset.strings.length - 1,
    );
  }

  void setReferenceA4(double a4) {
    final currentPresetId = state.preset.id;
    final newPreset = TuningPreset.allPresets(a4: a4).firstWhere(
      (p) => p.id == currentPresetId,
      orElse: () => TuningPreset.standard(a4: a4),
    );
    state = state.copyWith(
      referenceA4: a4,
      preset: newPreset,
    );
  }

  void setVibrationEnabled(bool enabled) {
    state = state.copyWith(vibrationEnabled: enabled);
  }

  void setAutoDetect(bool enabled) {
    state = state.copyWith(autoDetect: enabled);
  }
}

final tunerProvider = NotifierProvider<TunerNotifier, TunerState>(() {
  return TunerNotifier();
});
