import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vibration/vibration.dart';
import '../l10n/app_localizations.dart';
import '../providers/tuner_provider.dart';
import '../providers/audio_processor_provider.dart';
import '../providers/settings_provider.dart';
import '../models/tuning_preset.dart';
import '../theme/app_themes.dart';
import '../widgets/tuner_gauge.dart';
import '../widgets/strobe_display.dart';
import '../widgets/glassmorphic_container.dart';
import '../services/reference_tone_service.dart';

enum DisplayMode { gauge, strobe }

class TunerPage extends ConsumerStatefulWidget {
  const TunerPage({super.key});

  @override
  ConsumerState<TunerPage> createState() => _TunerPageState();
}

class _TunerPageState extends ConsumerState<TunerPage> with WidgetsBindingObserver {
  bool _hasVibrated = false;
  DisplayMode _displayMode = DisplayMode.gauge;
  final ReferenceToneService _refTone = ReferenceToneService();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refTone.onComplete = () {
      if (mounted) {
        _startAudio();
        setState(() {});
      }
    };
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startAudio();
      _syncSettings();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final processor = ref.read(audioProcessorProvider);
    if (state == AppLifecycleState.paused) {
      processor.stop();
    } else if (state == AppLifecycleState.resumed) {
      _startAudio();
    }
  }

  void _syncSettings() {
    final settings = ref.read(settingsProvider);
    final tunerNotifier = ref.read(tunerProvider.notifier);
    tunerNotifier.setVibrationEnabled(settings.vibrationEnabled);
    tunerNotifier.setReferenceA4(settings.referenceA4);
    tunerNotifier.setAutoDetect(settings.autoDetect);
  }

  Future<void> _startAudio() async {
    final processor = ref.read(audioProcessorProvider);
    try {
      await processor.start(ref);
    } catch (e) {
      debugPrint('Audio start error: $e');
    }
  }

  Future<void> _stopAudioAndPlayRefTone(double frequency, {InstrumentType instrumentType = InstrumentType.guitar, int stringIndex = 0}) async {
    final processor = ref.read(audioProcessorProvider);
    await processor.stop();
    await _refTone.play(frequency, instrumentType: instrumentType, stringIndex: stringIndex);
  }

  void _checkVibration(TunerState tunerState) {
    if (!tunerState.vibrationEnabled) return;

    final inTune = tunerState.cents.abs() <= 5 && tunerState.detectedFrequency > 0;
    if (inTune && !_hasVibrated) {
      _hasVibrated = true;
      Vibration.vibrate(duration: 50).catchError((_) {});
    } else if (!inTune) {
      _hasVibrated = false;
    }
  }

  String _getPresetName(S s, TuningPreset preset) {
    switch (preset.nameKey) {
      case 'presetStandard':
        return s.presetStandard;
      case 'presetDropD':
        return s.presetDropD;
      case 'presetOpenG':
        return s.presetOpenG;
      case 'presetDadgad':
        return s.presetDadgad;
      case 'presetUkuleleStandard':
        return s.presetUkuleleStandard;
      default:
        return preset.nameKey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final tunerState = ref.watch(tunerProvider);
    final tunerNotifier = ref.read(tunerProvider.notifier);
    final colors = Theme.of(context).extension<CustomColors>()!;
    final s = S.of(context)!;

    ref.listen(settingsProvider, (prev, next) {
      tunerNotifier.setVibrationEnabled(next.vibrationEnabled);
      tunerNotifier.setReferenceA4(next.referenceA4);
      tunerNotifier.setAutoDetect(next.autoDetect);
    });

    ref.listen(tunerProvider, (prev, next) {
      _checkVibration(next);
    });

    return Scaffold(
      backgroundColor: colors.scaffoldBackground,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 8),
            _buildTopControls(s, colors, tunerState, tunerNotifier),
            const SizedBox(height: 8),
            Expanded(
              child: GlassMorphicContainer(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(16),
                child: _displayMode == DisplayMode.gauge
                    ? TunerGauge(
                        cents: tunerState.cents,
                        noteName: tunerState.noteName,
                        frequency: tunerState.detectedFrequency,
                        stringLabel: tunerState.stringLabelKey,
                      )
                    : StrobeDisplay(cents: tunerState.cents),
              ),
            ),
            const SizedBox(height: 12),
            _buildVolumeBar(tunerState, colors, s),
            const SizedBox(height: 12),
            _buildStringSelector(tunerState, tunerNotifier, colors),
            const SizedBox(height: 12),
            _buildBottomControls(tunerState, tunerNotifier, colors, s),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildTopControls(S s, CustomColors colors, TunerState state, TunerNotifier notifier) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          _buildInstrumentChip(s, state, notifier, colors),
          const Spacer(),
          GlassMorphicContainer(
            borderRadius: 20,
            blurSigma: 3,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: SegmentedButton<DisplayMode>(
              segments: [
                ButtonSegment(value: DisplayMode.gauge, icon: const Icon(Icons.speed_rounded, size: 16)),
                ButtonSegment(value: DisplayMode.strobe, icon: const Icon(Icons.storm_rounded, size: 16)),
              ],
              selected: {_displayMode},
              onSelectionChanged: (modes) => setState(() => _displayMode = modes.first),
              style: ButtonStyle(visualDensity: VisualDensity.compact),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInstrumentChip(S s, TunerState state, TunerNotifier notifier, CustomColors colors) {
    return GlassMorphicContainer(
      borderRadius: 20,
      blurSigma: 3,
      padding: EdgeInsets.zero,
      child: ActionChip(
        avatar: Icon(state.instrumentType == InstrumentType.guitar ? Icons.music_note : Icons.album, size: 16, color: colors.accentColor),
        label: Text(state.instrumentType == InstrumentType.guitar ? s.instrumentGuitar : s.instrumentUkulele, style: TextStyle(fontSize: 13, color: colors.textPrimary)),
        onPressed: () => _showInstrumentPicker(s, state, notifier),
      ),
    );
  }

  Widget _buildVolumeBar(TunerState state, CustomColors colors, S s) {
    final rms = state.detectedFrequency > 0 ? 0.5 : 0.0;
    final clampedRms = rms.clamp(0.0, 1.0);
    final isLow = state.detectedFrequency <= 0;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0),
      child: Column(
        children: [
          Row(
            children: [
              Text(s.volumeLabel, style: TextStyle(fontSize: 12, color: colors.textSecondary)),
              const SizedBox(width: 8),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: clampedRms,
                    minHeight: 6,
                    backgroundColor: colors.textSecondary.withValues(alpha: 0.15),
                    valueColor: AlwaysStoppedAnimation<Color>(clampedRms < 0.1 ? Colors.redAccent : colors.accentColor),
                  ),
                ),
              ),
            ],
          ),
          if (isLow)
            Padding(padding: const EdgeInsets.only(top: 4), child: Text(s.volumeTooLow, style: TextStyle(fontSize: 11, color: Colors.redAccent))),
        ],
      ),
    );
  }

  Widget _buildStringSelector(TunerState state, TunerNotifier notifier, CustomColors colors) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: state.preset.strings.reversed.map((guitarString) {
          final isSelected = guitarString.index == state.selectedStringIndex;
          final isInTune = isSelected && state.cents.abs() <= 5 && state.detectedFrequency > 0;

          return GestureDetector(
            onTap: () {
              notifier.selectString(guitarString.index);
              _stopAudioAndPlayRefTone(
                guitarString.frequency,
                instrumentType: state.instrumentType,
                stringIndex: guitarString.index,
              );
            },
            child: GlassMorphicContainer(
              borderRadius: 24,
              blurSigma: 3,
              padding: EdgeInsets.zero,
              width: 48,
              height: 48,
              overlayColor: isInTune
                  ? Colors.green.withValues(alpha: 0.5)
                  : isSelected
                      ? colors.accentColor.withValues(alpha: 0.4)
                      : colors.glassOverlay,
              border: isSelected
                  ? Border.all(color: colors.accentColor, width: 2)
                  : Border.all(color: Colors.white.withValues(alpha: 0.15), width: 0.5),
              child: Center(
                child: Text(
                  guitarString.note,
                  style: TextStyle(
                    color: isSelected || isInTune ? Colors.white : colors.textPrimary,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPresetSelector(TunerState state, TunerNotifier notifier, CustomColors colors, S s) {
    return GlassMorphicContainer(
      borderRadius: 20,
      blurSigma: 3,
      padding: EdgeInsets.zero,
      child: OutlinedButton.icon(
        onPressed: () => _showPresetPicker(notifier, state, s),
        icon: Icon(Icons.music_note, color: colors.accentColor),
        label: Text(_getPresetName(s, state.preset), style: TextStyle(color: colors.textPrimary)),
        style: OutlinedButton.styleFrom(side: BorderSide(color: colors.accentColor.withValues(alpha: 0.3))),
      ),
    );
  }

  Widget _buildBottomControls(TunerState state, TunerNotifier notifier, CustomColors colors, S s) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(child: _buildPresetSelector(state, notifier, colors, s)),
          const SizedBox(width: 8),
          _buildRefToneButton(state, colors, s),
        ],
      ),
    );
  }

  Widget _buildRefToneButton(TunerState state, CustomColors colors, S s) {
    final isPlaying = _refTone.isPlaying;
    return GlassMorphicContainer(
      borderRadius: 20,
      blurSigma: 3,
      padding: EdgeInsets.zero,
      child: FilledButton.tonalIcon(
        onPressed: () async {
          if (isPlaying) {
            await _refTone.stop();
            _startAudio();
          } else {
            _stopAudioAndPlayRefTone(
              state.targetFrequency > 0 ? state.targetFrequency : state.referenceA4,
              instrumentType: state.instrumentType,
              stringIndex: state.selectedStringIndex,
            );
          }
          setState(() {});
        },
        icon: Icon(isPlaying ? Icons.stop : Icons.volume_up),
        label: Text(isPlaying ? s.referenceToneStop : s.referenceTone),
        style: FilledButton.styleFrom(backgroundColor: colors.accentColor.withValues(alpha: 0.2), foregroundColor: colors.accentColor),
      ),
    );
  }

  void _showInstrumentPicker(S s, TunerState state, TunerNotifier notifier) {
    final colors = Theme.of(context).extension<CustomColors>()!;
    showDialog(
      context: context,
      builder: (ctx) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: SimpleDialog(
              backgroundColor: colors.glassOverlay,
              title: Text(s.instrumentSelect, style: TextStyle(color: colors.textPrimary)),
              children: InstrumentType.values.map((type) {
                final label = type == InstrumentType.guitar ? s.instrumentGuitar : s.instrumentUkulele;
                return ListTile(
                  title: Text(label, style: TextStyle(color: colors.textPrimary)),
                  trailing: type == state.instrumentType ? Icon(Icons.check, color: colors.accentColor) : null,
                  onTap: () {
                    notifier.setInstrumentType(type);
                    Navigator.pop(ctx);
                  },
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }

  void _showPresetPicker(TunerNotifier notifier, TunerState state, S s) {
    final colors = Theme.of(context).extension<CustomColors>()!;
    final presets = state.instrumentType == InstrumentType.guitar
        ? TuningPreset.guitarPresets(a4: state.referenceA4)
        : TuningPreset.ukulelePresets(a4: state.referenceA4);

    showModalBottomSheet(
      context: context,
      backgroundColor: colors.glassOverlay,
      builder: (ctx) {
        return ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: presets.map((preset) {
                  return ListTile(
                    title: Text(_getPresetName(s, preset), style: TextStyle(color: colors.textPrimary)),
                    trailing: preset.id == state.preset.id ? Icon(Icons.check, color: colors.accentColor) : null,
                    onTap: () {
                      notifier.setPreset(preset);
                      Navigator.pop(ctx);
                    },
                  );
                }).toList(),
              ),
            ),
          ),
        );
      },
    );
  }
}
