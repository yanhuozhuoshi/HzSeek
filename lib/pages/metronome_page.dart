import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/app_localizations.dart';
import '../theme/app_themes.dart';
import '../widgets/glassmorphic_container.dart';
import '../models/metronome_preset.dart';
import '../providers/metronome_provider.dart';
import '../services/metronome_engine.dart';

class MetronomePage extends ConsumerStatefulWidget {
  const MetronomePage({super.key});

  @override
  ConsumerState<MetronomePage> createState() => _MetronomePageState();
}

class _MetronomePageState extends ConsumerState<MetronomePage> with TickerProviderStateMixin {
  final MetronomeEngine _engine = MetronomeEngine();
  int _bpm = 120;
  int _currentBeat = -1;
  bool _isPlaying = false;

  late AnimationController _pulseController;
  late AnimationController _pendulumController;

  final List<DateTime> _tapTimes = [];

  @override
  void initState() {
    super.initState();
    _engine.init();
    _engine.onBeat = (beat) {
      if (mounted) {
        setState(() => _currentBeat = beat);
        _pulseController.forward(from: 0);
      }
    };
    _engine.onStopped = () {
      if (mounted) setState(() { _isPlaying = false; _currentBeat = -1; });
    };

    _pulseController = AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
    _pendulumController = AnimationController(vsync: this, duration: _beatDuration);
  }

  Duration get _beatDuration => Duration(microseconds: (60000000 / _bpm).round());

  @override
  void dispose() {
    _engine.dispose();
    _pulseController.dispose();
    _pendulumController.dispose();
    super.dispose();
  }

  void _start() {
    final metroState = ref.read(metronomeProvider);
    _engine.setBpm(_bpm);
    _engine.setBeatPattern(metroState.currentBeatPattern);
    _engine.setTimbre(metroState.timbre);
    _engine.start();
    setState(() {
      _isPlaying = true;
      _currentBeat = 0;
    });
    _pendulumController.duration = _beatDuration;
    _pendulumController.repeat();
    _pulseController.forward(from: 0);
  }

  void _stop() {
    _engine.stop();
    _pendulumController.stop();
    _pulseController.reset();
    setState(() {
      _isPlaying = false;
      _currentBeat = -1;
    });
  }

  void _onTapTempo() {
    final now = DateTime.now();
    _tapTimes.removeWhere((t) => now.difference(t).inSeconds > 3);
    _tapTimes.add(now);
    if (_tapTimes.length >= 2) {
      double totalInterval = 0;
      for (int i = 1; i < _tapTimes.length; i++) {
        totalInterval += _tapTimes[i].difference(_tapTimes[i - 1]).inMilliseconds;
      }
      final avgInterval = totalInterval / (_tapTimes.length - 1);
      final newBpm = (60000 / avgInterval).round().clamp(40, 220);
      setState(() {
        _bpm = newBpm;
        _pendulumController.duration = _beatDuration;
        if (_isPlaying) { _engine.setBpm(_bpm); }
      });
    }
  }

  String _getTempoMarking() {
    if (_bpm < 60) return 'Largo';
    if (_bpm < 72) return 'Adagio';
    if (_bpm < 92) return 'Andante';
    if (_bpm < 114) return 'Moderato';
    if (_bpm < 140) return 'Allegro';
    if (_bpm < 168) return 'Vivace';
    return 'Presto';
  }

  String _getPresetName(S s, MetronomePreset preset) {
    switch (preset.nameKey) {
      case 'metroTs24': return s.metroTs24;
      case 'metroTs34': return s.metroTs34;
      case 'metroTs44': return s.metroTs44;
      case 'metroTs54': return s.metroTs54;
      case 'metroTs68': return s.metroTs68;
      case 'metroTs78': return s.metroTs78;
      case 'metroTs98': return s.metroTs98;
      case 'metroTs128': return s.metroTs128;
      case 'metroWaltz': return s.metroWaltz;
      case 'metroMarch': return s.metroMarch;
      case 'metroSamba': return s.metroSamba;
      case 'metroRumba': return s.metroRumba;
      default: return preset.nameKey;
    }
  }

  String _getPresetDesc(S s, MetronomePreset preset) {
    switch (preset.descriptionKey) {
      case 'metroTs24Desc': return s.metroTs24Desc;
      case 'metroTs34Desc': return s.metroTs34Desc;
      case 'metroTs44Desc': return s.metroTs44Desc;
      case 'metroTs54Desc': return s.metroTs54Desc;
      case 'metroTs68Desc': return s.metroTs68Desc;
      case 'metroTs78Desc': return s.metroTs78Desc;
      case 'metroTs98Desc': return s.metroTs98Desc;
      case 'metroTs128Desc': return s.metroTs128Desc;
      case 'metroWaltzDesc': return s.metroWaltzDesc;
      case 'metroMarchDesc': return s.metroMarchDesc;
      case 'metroSambaDesc': return s.metroSambaDesc;
      case 'metroRumbaDesc': return s.metroRumbaDesc;
      default: return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<CustomColors>()!;
    final s = S.of(context)!;
    final metroState = ref.watch(metronomeProvider);

    ref.listen(metronomeProvider, (prev, next) {
      if (prev?.timbre != next.timbre) {
        _engine.setTimbre(next.timbre);
      }
      if (prev?.currentBeatPattern != next.currentBeatPattern) {
        _engine.setBeatPattern(next.currentBeatPattern);
        if (_isPlaying) {
          _stop();
          _start();
        }
      }
    });

    final currentPattern = metroState.currentBeatPattern;

    return Scaffold(
      backgroundColor: colors.scaffoldBackground,
      appBar: AppBar(title: Text(s.metronomeTitle), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8),
        child: Column(
          children: [
            const SizedBox(height: 8),
            _buildPendulum(colors),
            const SizedBox(height: 12),
            _buildBeatIndicators(colors, currentPattern),
            const SizedBox(height: 20),
            GlassMorphicContainer(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: _buildBpmControl(colors, s),
            ),
            const SizedBox(height: 16),
            _buildTimbreSelector(colors, s, metroState),
            const SizedBox(height: 16),
            _buildPresetDropdown(colors, s, metroState),
            if (metroState.customPatterns.isNotEmpty) ...[
              const SizedBox(height: 12),
              _buildCustomDropdown(colors, s, metroState),
            ],
            const SizedBox(height: 16),
            _buildBottomControls(colors, s),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildPendulum(CustomColors colors) {
    return SizedBox(
      height: 100,
      child: AnimatedBuilder(
        animation: _pendulumController,
        builder: (context, child) {
          final t = _pendulumController.value;
          final angle = sin(t * 2 * pi) * 0.5;
          return CustomPaint(
            size: Size.infinite,
            painter: _PendulumPainter(
              angle: angle,
              accentColor: colors.accentColor,
              primaryColor: colors.primaryColor,
              glassOverlay: colors.glassOverlay,
              isPlaying: _isPlaying,
            ),
          );
        },
      ),
    );
  }

  Widget _buildBeatIndicators(CustomColors colors, List<BeatType> pattern) {
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        return Wrap(
          alignment: WrapAlignment.center,
          spacing: 6,
          runSpacing: 8,
          children: List.generate(pattern.length, (index) {
            final isActive = _isPlaying && index == _currentBeat;
            final beatType = pattern[index];
            final isAccent = beatType == BeatType.accent;
            final isMedium = beatType == BeatType.medium;
            final isMute = beatType == BeatType.mute;
            final pulseScale = isActive ? 1.0 + _pulseController.value * 0.4 : 1.0;
            final pulseOpacity = isActive ? 1.0 - _pulseController.value * 0.3 : 0.4;

            Color beatColor;
            if (isMute) {
              beatColor = colors.textSecondary.withValues(alpha: 0.2);
            } else if (isAccent) {
              beatColor = colors.accentColor;
            } else if (isMedium) {
              beatColor = colors.primaryColor;
            } else {
              beatColor = colors.primaryColor.withValues(alpha: 0.6);
            }

            final size = isAccent ? 38.0 : (isMedium ? 34.0 : 30.0);

            return Transform.scale(
              scale: pulseScale,
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isActive ? beatColor.withValues(alpha: pulseOpacity) : colors.glassOverlay,
                  border: Border.all(
                    color: isActive ? beatColor : (isMute ? colors.textSecondary.withValues(alpha: 0.1) : beatColor.withValues(alpha: 0.3)),
                    width: isActive ? 2.5 : 1,
                  ),
                  boxShadow: isActive && !isMute
                      ? [BoxShadow(color: beatColor.withValues(alpha: 0.4), blurRadius: 12, spreadRadius: 2)]
                      : null,
                ),
                child: Center(
                  child: isMute
                      ? Icon(Icons.volume_off, size: 12, color: colors.textSecondary.withValues(alpha: 0.3))
                      : Text(
                          '${index + 1}',
                          style: TextStyle(
                            fontSize: isAccent ? 15 : 12,
                            fontWeight: FontWeight.bold,
                            color: isActive ? Colors.white : colors.textSecondary,
                          ),
                        ),
                ),
              ),
            );
          }),
        );
      },
    );
  }

  Widget _buildBpmControl(CustomColors colors, S s) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text('$_bpm', style: TextStyle(fontSize: 56, fontWeight: FontWeight.bold, color: colors.accentColor, height: 1.0)),
            const SizedBox(width: 8),
            Text(s.metronomeBpm, style: TextStyle(fontSize: 14, color: colors.textSecondary)),
          ],
        ),
        const SizedBox(height: 2),
        Text(_getTempoMarking(), style: TextStyle(fontSize: 13, color: colors.textSecondary, fontStyle: FontStyle.italic)),
        const SizedBox(height: 16),
        SliderTheme(
          data: SliderThemeData(
            activeTrackColor: colors.accentColor,
            inactiveTrackColor: colors.textSecondary.withValues(alpha: 0.12),
            thumbColor: colors.accentColor,
            overlayColor: colors.accentColor.withValues(alpha: 0.12),
            trackHeight: 4,
          ),
          child: Slider(
            value: _bpm.toDouble(),
            min: 40,
            max: 220,
            onChanged: (val) {
              setState(() {
                _bpm = val.round();
                _pendulumController.duration = _beatDuration;
                if (_isPlaying) _engine.setBpm(_bpm);
              });
            },
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('40', style: TextStyle(fontSize: 11, color: colors.textSecondary)),
            Text('220', style: TextStyle(fontSize: 11, color: colors.textSecondary)),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _bpmButton(colors, Icons.remove, () {
              setState(() {
                _bpm = max(40, _bpm - (_bpm > 100 ? 5 : 1));
                _pendulumController.duration = _beatDuration;
                if (_isPlaying) _engine.setBpm(_bpm);
              });
            }),
            const SizedBox(width: 16),
            _bpmButton(colors, Icons.add, () {
              setState(() {
                _bpm = min(220, _bpm + (_bpm >= 100 ? 5 : 1));
                _pendulumController.duration = _beatDuration;
                if (_isPlaying) _engine.setBpm(_bpm);
              });
            }),
          ],
        ),
      ],
    );
  }

  Widget _bpmButton(CustomColors colors, IconData icon, VoidCallback onPressed) {
    return GlassMorphicContainer(
      borderRadius: 20,
      blurSigma: 3,
      padding: EdgeInsets.zero,
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon, color: colors.textPrimary),
        style: IconButton.styleFrom(backgroundColor: Colors.transparent),
      ),
    );
  }

  Widget _buildTimbreSelector(CustomColors colors, S s, MetronomeState metroState) {
    final timbreItems = [
      (MetronomeTimbre.electronic, Icons.electric_bolt, s.metroTimbreElectronic),
      (MetronomeTimbre.classic, Icons.settings, s.metroTimbreClassic),
      (MetronomeTimbre.wood, Icons.forest, s.metroTimbreWood),
      (MetronomeTimbre.drum, Icons.album, s.metroTimbreDrum),
    ];

    return GlassMorphicContainer(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      overlayColor: colors.glassOverlay.withValues(alpha: 0.95),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(s.metroTimbre, style: TextStyle(fontSize: 13, color: colors.textSecondary, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          DropdownButton<MetronomeTimbre>(
            value: metroState.timbre,
            isExpanded: true,
            underline: const SizedBox.shrink(),
            icon: Icon(Icons.arrow_drop_down, color: colors.accentColor),
            style: TextStyle(color: colors.textPrimary, fontSize: 14),
            dropdownColor: colors.scaffoldBackground,
            borderRadius: BorderRadius.circular(12),
            items: timbreItems.map((item) {
              return DropdownMenuItem<MetronomeTimbre>(
                value: item.$1,
                child: Row(
                  children: [
                    Icon(item.$2, size: 18, color: colors.accentColor),
                    const SizedBox(width: 8),
                    Text(item.$3),
                  ],
                ),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                ref.read(metronomeProvider.notifier).setTimbre(value);
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPresetDropdown(CustomColors colors, S s, MetronomeState metroState) {
    final currentPreset = MetronomePreset.presets.firstWhere(
      (p) => p.id == metroState.selectedPresetId,
      orElse: () => MetronomePreset.presets[2],
    );
    final isCustomActive = metroState.activeCustomPattern != null;

    return GlassMorphicContainer(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      overlayColor: colors.glassOverlay.withValues(alpha: 0.95),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(s.metroPresetTitle, style: TextStyle(fontSize: 13, color: colors.textSecondary, fontWeight: FontWeight.w600)),
              const Spacer(),
              GestureDetector(
                onTap: () => _showCustomPatternEditor(context, s, colors, null),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.add, size: 16, color: colors.accentColor),
                    Text(s.metroCustomAdd, style: TextStyle(fontSize: 12, color: colors.accentColor)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          DropdownButton<String>(
            value: isCustomActive ? null : metroState.selectedPresetId,
            isExpanded: true,
            underline: const SizedBox.shrink(),
            icon: Icon(Icons.arrow_drop_down, color: colors.accentColor),
            hint: isCustomActive
                ? Text(metroState.activeCustomPattern!.name, style: TextStyle(color: colors.accentColor, fontWeight: FontWeight.bold))
                : null,
            style: TextStyle(color: colors.textPrimary, fontSize: 14),
            dropdownColor: colors.scaffoldBackground,
            borderRadius: BorderRadius.circular(12),
            items: MetronomePreset.presets.map((preset) {
              return DropdownMenuItem<String>(
                value: preset.id,
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(_getPresetName(s, preset), style: TextStyle(fontWeight: FontWeight.w500)),
                          Text(_getPresetDesc(s, preset), style: TextStyle(fontSize: 11, color: colors.textSecondary)),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                ref.read(metronomeProvider.notifier).selectPreset(value);
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCustomDropdown(CustomColors colors, S s, MetronomeState metroState) {
    return GlassMorphicContainer(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      overlayColor: colors.glassOverlay.withValues(alpha: 0.95),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(s.metroCustomTitle, style: TextStyle(fontSize: 13, color: colors.textSecondary, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          DropdownButton<String>(
            value: metroState.activeCustomPattern?.id,
            isExpanded: true,
            underline: const SizedBox.shrink(),
            icon: Icon(Icons.arrow_drop_down, color: colors.accentColor),
            hint: Text(s.metroCustomTitle, style: TextStyle(color: colors.textSecondary)),
            style: TextStyle(color: colors.textPrimary, fontSize: 14),
            dropdownColor: colors.scaffoldBackground,
            borderRadius: BorderRadius.circular(12),
            items: metroState.customPatterns.map((pattern) {
              return DropdownMenuItem<String>(
                value: pattern.id,
                child: Row(
                  children: [
                    Expanded(child: Text('${pattern.name} (${pattern.beats.length}拍)')),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).maybePop();
                        _showCustomPatternEditor(context, s, colors, pattern);
                      },
                      child: Icon(Icons.edit, size: 18, color: colors.textSecondary),
                    ),
                  ],
                ),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                final pattern = metroState.customPatterns.firstWhere((p) => p.id == value);
                ref.read(metronomeProvider.notifier).selectCustomPattern(pattern);
              }
            },
          ),
        ],
      ),
    );
  }

  void _showCustomPatternEditor(BuildContext context, S s, CustomColors colors, CustomPattern? existing) {
    int beatCount = existing?.beats.length ?? 4;
    List<BeatType> beatTypes = existing != null
        ? List.from(existing.beats)
        : List.filled(4, BeatType.weak);
    String name = existing?.name ?? '';
    final nameController = TextEditingController(text: name);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: colors.glassOverlay,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(s.metroCustomEdit, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: colors.textPrimary)),
                      const SizedBox(height: 16),
                      TextField(
                        controller: nameController,
                        style: TextStyle(color: colors.textPrimary),
                        decoration: InputDecoration(
                          labelText: s.metroCustomName,
                          labelStyle: TextStyle(color: colors.textSecondary),
                          enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: colors.textSecondary.withValues(alpha: 0.3))),
                          focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: colors.accentColor)),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Text(s.metroCustomBeats, style: TextStyle(fontSize: 14, color: colors.textPrimary)),
                          const Spacer(),
                          IconButton(
                            onPressed: () {
                              if (beatCount > 1) {
                                setModalState(() {
                                  beatCount--;
                                  if (beatTypes.length > beatCount) beatTypes.removeLast();
                                });
                              }
                            },
                            icon: Icon(Icons.remove_circle_outline, color: colors.accentColor),
                          ),
                          Text('$beatCount', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: colors.accentColor)),
                          IconButton(
                            onPressed: () {
                              if (beatCount < 16) {
                                setModalState(() {
                                  beatCount++;
                                  beatTypes.add(BeatType.weak);
                                });
                              }
                            },
                            icon: Icon(Icons.add_circle_outline, color: colors.accentColor),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(s.metroCustomBeatEdit, style: TextStyle(fontSize: 12, color: colors.textSecondary)),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: List.generate(beatTypes.length, (index) {
                          final bt = beatTypes[index];
                          Color bgColor;
                          String label;
                          switch (bt) {
                            case BeatType.accent:
                              bgColor = colors.accentColor;
                              label = s.metroBeatAccent;
                            case BeatType.medium:
                              bgColor = colors.primaryColor;
                              label = s.metroBeatMedium;
                            case BeatType.weak:
                              bgColor = colors.primaryColor.withValues(alpha: 0.4);
                              label = s.metroBeatWeak;
                            case BeatType.mute:
                              bgColor = colors.textSecondary.withValues(alpha: 0.2);
                              label = s.metroBeatMute;
                          }
                          return GestureDetector(
                            onTap: () {
                              setModalState(() {
                                final nextIndex = (bt.index + 1) % BeatType.values.length;
                                beatTypes[index] = BeatType.values[nextIndex];
                              });
                            },
                            child: Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                color: bgColor.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: bgColor, width: 2),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text('${index + 1}', style: TextStyle(fontSize: 11, color: colors.textSecondary)),
                                  Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: bgColor)),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          if (existing != null)
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () {
                                  ref.read(metronomeProvider.notifier).deleteCustomPattern(existing.id);
                                  Navigator.pop(ctx);
                                },
                                style: OutlinedButton.styleFrom(foregroundColor: Colors.redAccent, side: const BorderSide(color: Colors.redAccent)),
                                child: Text(s.metroDelete),
                              ),
                            ),
                          if (existing != null) const SizedBox(width: 12),
                          Expanded(
                            child: FilledButton(
                              onPressed: () {
                                final patternName = nameController.text.trim().isEmpty
                                    ? '${s.metroCustomTitle}-${beatCount}'
                                    : nameController.text.trim();
                                final pattern = CustomPattern(
                                  id: existing?.id ?? 'custom_${DateTime.now().millisecondsSinceEpoch}',
                                  name: patternName,
                                  beats: List.from(beatTypes),
                                );
                                ref.read(metronomeProvider.notifier).saveCustomPattern(pattern);
                                Navigator.pop(ctx);
                              },
                              style: FilledButton.styleFrom(backgroundColor: colors.accentColor),
                              child: Text(s.metroSave, style: const TextStyle(fontWeight: FontWeight.bold)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildBottomControls(CustomColors colors, S s) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        GlassMorphicContainer(
          borderRadius: 28,
          blurSigma: 3,
          padding: EdgeInsets.zero,
          child: IconButton.outlined(
            onPressed: _onTapTempo,
            icon: Icon(Icons.touch_app_outlined, color: colors.accentColor),
            tooltip: 'Tap Tempo',
            style: IconButton.styleFrom(padding: const EdgeInsets.all(16)),
          ),
        ),
        _buildPlayButton(colors, s),
        GlassMorphicContainer(
          borderRadius: 28,
          blurSigma: 3,
          padding: EdgeInsets.zero,
          child: IconButton.outlined(
            onPressed: () {
              setState(() {
                _bpm = 120;
                _pendulumController.duration = _beatDuration;
                if (_isPlaying) _engine.setBpm(_bpm);
              });
            },
            icon: Icon(Icons.refresh, color: colors.textSecondary),
            tooltip: 'Reset 120',
            style: IconButton.styleFrom(padding: const EdgeInsets.all(16)),
          ),
        ),
      ],
    );
  }

  Widget _buildPlayButton(CustomColors colors, S s) {
    return GestureDetector(
      onTap: _isPlaying ? _stop : _start,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: _isPlaying ? Colors.redAccent.withValues(alpha: 0.3) : colors.accentColor.withValues(alpha: 0.3),
          border: Border.all(
            color: _isPlaying ? Colors.redAccent : colors.accentColor,
            width: 2.5,
          ),
          boxShadow: [
            BoxShadow(
              color: (_isPlaying ? Colors.redAccent : colors.accentColor).withValues(alpha: 0.3),
              blurRadius: 20,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Icon(
          _isPlaying ? Icons.stop_rounded : Icons.play_arrow_rounded,
          size: 44,
          color: _isPlaying ? Colors.redAccent : colors.accentColor,
        ),
      ),
    );
  }
}

class _PendulumPainter extends CustomPainter {
  final double angle;
  final Color accentColor;
  final Color primaryColor;
  final Color glassOverlay;
  final bool isPlaying;

  _PendulumPainter({
    required this.angle,
    required this.accentColor,
    required this.primaryColor,
    required this.glassOverlay,
    required this.isPlaying,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final pivotY = 12.0;
    final rodLength = size.height * 0.7;
    final bobRadius = 14.0;

    final pivotPaint = Paint()..color = accentColor.withValues(alpha: 0.6);
    canvas.drawCircle(Offset(cx, pivotY), 4, pivotPaint);

    final endX = cx + sin(angle) * rodLength;
    final endY = pivotY + cos(angle) * rodLength;

    final rodPaint = Paint()
      ..color = accentColor.withValues(alpha: 0.4)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(cx, pivotY), Offset(endX, endY), rodPaint);

    final bobPaint = Paint()
      ..color = isPlaying ? accentColor : glassOverlay
      ..style = PaintingStyle.fill;
    final bobBorderPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawCircle(Offset(endX, endY), bobRadius, bobPaint);
    canvas.drawCircle(Offset(endX, endY), bobRadius, bobBorderPaint);

    final arcPaint = Paint()
      ..color = primaryColor.withValues(alpha: 0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final arcRect = Rect.fromCircle(center: Offset(cx, pivotY), radius: rodLength * 0.3);
    canvas.drawArc(arcRect, pi * 0.35, pi * 0.3, false, arcPaint);

    final tickPaint = Paint()
      ..color = primaryColor.withValues(alpha: 0.15)
      ..strokeWidth = 1;
    for (double a = -0.5; a <= 0.5; a += 0.25) {
      final tx = cx + sin(a) * rodLength * 0.3;
      final ty = pivotY + cos(a) * rodLength * 0.3;
      final tx2 = cx + sin(a) * rodLength * 0.35;
      final ty2 = pivotY + cos(a) * rodLength * 0.35;
      canvas.drawLine(Offset(tx, ty), Offset(tx2, ty2), tickPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _PendulumPainter oldDelegate) {
    return angle != oldDelegate.angle || isPlaying != oldDelegate.isPlaying;
  }
}
