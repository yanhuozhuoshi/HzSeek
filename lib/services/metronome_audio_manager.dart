import 'dart:typed_data';
import 'dart:math';
import 'package:audioplayers/audioplayers.dart';
import '../models/metronome_preset.dart';

class MetronomeAudioManager {
  static const int _sampleRate = 44100;

  final Map<String, Uint8List> _cache = {};
  final Map<String, AudioPlayer> _players = {};
  MetronomeTimbre _timbre = MetronomeTimbre.electronic;

  MetronomeTimbre get timbre => _timbre;

  void setTimbre(MetronomeTimbre timbre) {
    _timbre = timbre;
    _cache.clear();
    _preload();
  }

  void init() {
    _preload();
  }

  void _preload() {
    for (final beatType in [BeatType.accent, BeatType.medium, BeatType.weak]) {
      final key = '${_timbre.name}_${beatType.name}';
      if (!_cache.containsKey(key)) {
        _cache[key] = _generateWav(beatType);
      }
      if (!_players.containsKey(key)) {
        _players[key] = AudioPlayer()..setReleaseMode(ReleaseMode.stop);
      }
    }
  }

  void playBeat(BeatType beatType) {
    if (beatType == BeatType.mute) return;
    final key = '${_timbre.name}_${beatType.name}';
    final player = _players[key];
    final bytes = _cache[key];
    if (player == null || bytes == null) return;
    player.stop().then((_) {
      player.play(BytesSource(bytes));
    }).catchError((_) {});
  }

  Uint8List _generateWav(BeatType beatType) {
    switch (_timbre) {
      case MetronomeTimbre.electronic:
        return _generateElectronic(beatType);
      case MetronomeTimbre.classic:
        return _generateClassic(beatType);
      case MetronomeTimbre.wood:
        return _generateWood(beatType);
      case MetronomeTimbre.drum:
        return _generateDrum(beatType);
    }
  }

  Uint8List _generateElectronic(BeatType beatType) {
    final durationMs = 50;
    final numSamples = _sampleRate * durationMs ~/ 1000;
    final freq = switch (beatType) {
      BeatType.accent => 2000.0,
      BeatType.medium => 1500.0,
      BeatType.weak => 1000.0,
      BeatType.mute => 1000.0,
    };
    final volume = switch (beatType) {
      BeatType.accent => 1.0,
      BeatType.medium => 0.7,
      BeatType.weak => 0.45,
      BeatType.mute => 0.0,
    };

    final samples = List<double>.filled(numSamples, 0.0);
    final halfSamples = numSamples ~/ 2;

    for (int i = 0; i < numSamples; i++) {
      final t = i / _sampleRate;
      double envelope;
      if (i < halfSamples) {
        envelope = i / halfSamples;
      } else {
        envelope = (numSamples - i) / (numSamples - halfSamples);
      }
      samples[i] = sin(2 * pi * freq * t) * envelope * volume;
    }
    return _samplesToWav(samples);
  }

  Uint8List _generateClassic(BeatType beatType) {
    final durationMs = 40;
    final numSamples = _sampleRate * durationMs ~/ 1000;
    final volume = switch (beatType) {
      BeatType.accent => 1.0,
      BeatType.medium => 0.6,
      BeatType.weak => 0.35,
      BeatType.mute => 0.0,
    };
    final clickFreq = switch (beatType) {
      BeatType.accent => 4000.0,
      BeatType.medium => 3000.0,
      BeatType.weak => 2500.0,
      BeatType.mute => 2500.0,
    };

    final samples = List<double>.filled(numSamples, 0.0);
    final rng = Random();
    final clickLen = (_sampleRate * 0.003).round();

    for (int i = 0; i < numSamples; i++) {
      final progress = i / numSamples;
      final envelope = (1.0 - progress) * (1.0 - progress);
      double s = 0;
      if (i < clickLen) {
        s = (rng.nextDouble() * 2.0 - 1.0) * 0.8 * (1.0 - i / clickLen);
      }
      s += sin(2 * pi * clickFreq * i / _sampleRate) * 0.5;
      samples[i] = s * envelope * volume;
    }
    return _samplesToWav(samples);
  }

  Uint8List _generateWood(BeatType beatType) {
    final durationMs = 60;
    final numSamples = _sampleRate * durationMs ~/ 1000;
    final volume = switch (beatType) {
      BeatType.accent => 1.0,
      BeatType.medium => 0.65,
      BeatType.weak => 0.38,
      BeatType.mute => 0.0,
    };
    final resFreq = switch (beatType) {
      BeatType.accent => 500.0,
      BeatType.medium => 650.0,
      BeatType.weak => 800.0,
      BeatType.mute => 500.0,
    };

    final samples = List<double>.filled(numSamples, 0.0);
    final rng = Random();
    final noiseLen = (_sampleRate * 0.004).round();

    for (int i = 0; i < numSamples; i++) {
      final progress = i / numSamples;
      double envelope;
      if (i < noiseLen) {
        envelope = 1.0;
      } else {
        final dp = (i - noiseLen) / (numSamples - noiseLen);
        envelope = exp(-12.0 * dp);
      }

      double s = 0;
      if (i < noiseLen) {
        s += (rng.nextDouble() * 2.0 - 1.0) * 0.7 * (1.0 - i / noiseLen);
      }
      s += sin(2 * pi * resFreq * i / _sampleRate) * 0.6;
      s += sin(2 * pi * resFreq * 2.02 * i / _sampleRate) * 0.25;
      s += sin(2 * pi * resFreq * 3.01 * i / _sampleRate) * 0.1;
      samples[i] = s * envelope * volume;
    }

    double maxAbs = 0;
    for (final s in samples) {
      if (s.abs() > maxAbs) maxAbs = s.abs();
    }
    if (maxAbs > 0) {
      for (int i = 0; i < numSamples; i++) {
        samples[i] /= maxAbs;
      }
    }
    return _samplesToWav(samples);
  }

  Uint8List _generateDrum(BeatType beatType) {
    switch (beatType) {
      case BeatType.accent:
        return _generateKick();
      case BeatType.medium:
        return _generateSnare();
      case BeatType.weak:
        return _generateHihat();
      case BeatType.mute:
        return _generateHihat();
    }
  }

  Uint8List _generateKick() {
    final durationMs = 80;
    final numSamples = _sampleRate * durationMs ~/ 1000;
    final samples = List<double>.filled(numSamples, 0.0);

    for (int i = 0; i < numSamples; i++) {
      final progress = i / numSamples;
      final freq = 150.0 * exp(-8.0 * progress) + 50.0;
      final envelope = exp(-6.0 * progress);
      samples[i] = sin(2 * pi * freq * i / _sampleRate) * envelope;
    }

    double maxAbs = 0;
    for (final s in samples) {
      if (s.abs() > maxAbs) maxAbs = s.abs();
    }
    if (maxAbs > 0) {
      for (int i = 0; i < numSamples; i++) {
        samples[i] /= maxAbs;
      }
    }
    return _samplesToWav(samples);
  }

  Uint8List _generateSnare() {
    final durationMs = 60;
    final numSamples = _sampleRate * durationMs ~/ 1000;
    final samples = List<double>.filled(numSamples, 0.0);
    final rng = Random();

    for (int i = 0; i < numSamples; i++) {
      final progress = i / numSamples;
      final envelope = exp(-10.0 * progress);
      double s = sin(2 * pi * 200.0 * i / _sampleRate) * 0.4;
      s += (rng.nextDouble() * 2.0 - 1.0) * 0.6;
      samples[i] = s * envelope * 0.7;
    }
    return _samplesToWav(samples);
  }

  Uint8List _generateHihat() {
    final durationMs = 30;
    final numSamples = _sampleRate * durationMs ~/ 1000;
    final samples = List<double>.filled(numSamples, 0.0);
    final rng = Random();

    for (int i = 0; i < numSamples; i++) {
      final progress = i / numSamples;
      final envelope = exp(-20.0 * progress);
      double s = 0;
      for (int h = 1; h <= 6; h++) {
        s += sin(2 * pi * 8000.0 * h * i / _sampleRate) * (1.0 / h);
      }
      s += (rng.nextDouble() * 2.0 - 1.0) * 0.5;
      samples[i] = s * envelope * 0.35;
    }

    double maxAbs = 0;
    for (final s in samples) {
      if (s.abs() > maxAbs) maxAbs = s.abs();
    }
    if (maxAbs > 0) {
      for (int i = 0; i < numSamples; i++) {
        samples[i] /= maxAbs;
      }
    }
    return _samplesToWav(samples);
  }

  Uint8List _samplesToWav(List<double> samples) {
    final numSamples = samples.length;
    final dataSize = numSamples * 2;
    final header = _buildWavHeader(dataSize);
    final pcmData = Uint8List(dataSize);

    for (int i = 0; i < numSamples; i++) {
      final sample = (samples[i] * 32767 * 0.9).toInt().clamp(-32768, 32767);
      pcmData[i * 2] = sample & 0xFF;
      pcmData[i * 2 + 1] = (sample >> 8) & 0xFF;
    }

    final result = Uint8List(44 + dataSize);
    result.setRange(0, 44, header);
    result.setRange(44, 44 + dataSize, pcmData);
    return result;
  }

  Uint8List _buildWavHeader(int dataSize) {
    final header = ByteData(44);
    header.setUint32(0, 0x52494646, Endian.big);
    header.setUint32(4, dataSize + 36, Endian.little);
    header.setUint32(8, 0x57415645, Endian.big);
    header.setUint32(12, 0x666d7420, Endian.big);
    header.setUint32(16, 16, Endian.little);
    header.setUint16(20, 1, Endian.little);
    header.setUint16(22, 1, Endian.little);
    header.setUint32(24, _sampleRate, Endian.little);
    header.setUint32(28, _sampleRate * 2, Endian.little);
    header.setUint16(32, 2, Endian.little);
    header.setUint16(34, 16, Endian.little);
    header.setUint32(36, 0x64617461, Endian.big);
    header.setUint32(40, dataSize, Endian.little);
    return header.buffer.asUint8List();
  }

  Future<void> dispose() async {
    for (final player in _players.values) {
      await player.dispose();
    }
    _players.clear();
    _cache.clear();
  }
}
