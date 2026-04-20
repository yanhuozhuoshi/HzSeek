import 'dart:typed_data';
import 'dart:math';
import 'package:audioplayers/audioplayers.dart';
import '../models/tuning_preset.dart';

class ReferenceToneService {
  final AudioPlayer _player = AudioPlayer();
  bool _isPlaying = false;
  void Function()? onComplete;

  static const int _sampleRate = 44100;

  bool get isPlaying => _isPlaying;

  ReferenceToneService() {
    _player.onPlayerComplete.listen((_) {
      _isPlaying = false;
      onComplete?.call();
    });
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

  List<double> _karplusStrong(double frequency, int numSamples, double brightness) {
    final period = (_sampleRate / frequency).round();
    final buffer = List<double>.filled(period, 0.0);
    final rng = Random();

    for (int i = 0; i < period; i++) {
      buffer[i] = rng.nextDouble() * 2.0 - 1.0;
    }

    final samples = List<double>.filled(numSamples, 0.0);
    final damping = 0.996 - (1.0 - brightness) * 0.01;

    for (int i = 0; i < numSamples; i++) {
      final idx = i % period;
      final nextIdx = (i + 1) % period;
      buffer[idx] = damping * 0.5 * (buffer[idx] + buffer[nextIdx]);
      samples[i] = buffer[idx];
    }

    return samples;
  }

  List<double> _generatePluckedString(
    double frequency,
    InstrumentType instrumentType,
    int stringIndex,
    int durationSec,
  ) {
    final numSamples = _sampleRate * durationSec;
    final samples = List<double>.filled(numSamples, 0.0);

    double brightness;
    double decayRate;
    double bodyGain;
    double bodyFreqRatio;

    if (instrumentType == InstrumentType.guitar) {
      brightness = 0.4 + stringIndex * 0.1;
      decayRate = 2.0 + stringIndex * 0.3;
      bodyGain = 0.15;
      bodyFreqRatio = 2.0;
    } else {
      brightness = 0.5 + stringIndex * 0.1;
      decayRate = 2.5 + stringIndex * 0.4;
      bodyGain = 0.12;
      bodyFreqRatio = 2.0;
    }

    brightness = brightness.clamp(0.3, 0.95);

    final ksSamples = _karplusStrong(frequency, numSamples, brightness);

    final bodyFreq = frequency * bodyFreqRatio;
    final bodySamples = List<double>.filled(numSamples, 0.0);
    for (int i = 0; i < numSamples; i++) {
      final t = i / _sampleRate;
      bodySamples[i] = sin(2 * pi * bodyFreq * t) * bodyGain;
    }

    final attackSamples = (_sampleRate * 0.005).round();
    final decaySamples = (_sampleRate * 0.05).round();
    final sustainLevel = 0.6;
    final releaseStart = (numSamples * 0.7).round();

    for (int i = 0; i < numSamples; i++) {
      double envelope;
      if (i < attackSamples) {
        envelope = i / attackSamples;
      } else if (i < attackSamples + decaySamples) {
        final decayProgress = (i - attackSamples) / decaySamples;
        envelope = 1.0 - (1.0 - sustainLevel) * decayProgress;
      } else if (i < releaseStart) {
        envelope = sustainLevel * exp(-decayRate * (i - attackSamples - decaySamples) / _sampleRate);
      } else {
        final releaseProgress = (i - releaseStart) / (numSamples - releaseStart);
        final currentLevel = sustainLevel * exp(-decayRate * (releaseStart - attackSamples - decaySamples) / _sampleRate);
        envelope = currentLevel * (1.0 - releaseProgress);
      }

      samples[i] = (ksSamples[i] + bodySamples[i]) * envelope;
    }

    double maxAbs = 0.0;
    for (final s in samples) {
      if (s.abs() > maxAbs) maxAbs = s.abs();
    }
    if (maxAbs > 0) {
      for (int i = 0; i < numSamples; i++) {
        samples[i] /= maxAbs;
      }
    }

    return samples;
  }

  Uint8List _samplesToWav(List<double> samples) {
    final numSamples = samples.length;
    final dataSize = numSamples * 2;
    final pcmData = Uint8List(dataSize);

    for (int i = 0; i < numSamples; i++) {
      final sample = (samples[i] * 32767 * 0.8).toInt().clamp(-32768, 32767);
      pcmData[i * 2] = sample & 0xFF;
      pcmData[i * 2 + 1] = (sample >> 8) & 0xFF;
    }

    final header = _buildWavHeader(dataSize);
    final result = Uint8List(44 + dataSize);
    result.setRange(0, 44, header);
    result.setRange(44, 44 + dataSize, pcmData);
    return result;
  }

  Future<void> play(double frequency, {InstrumentType instrumentType = InstrumentType.guitar, int stringIndex = 0}) async {
    if (_isPlaying) {
      await stop();
    }

    final samples = _generatePluckedString(frequency, instrumentType, stringIndex, 3);
    final wavBytes = _samplesToWav(samples);

    _isPlaying = true;

    try {
      await _player.play(BytesSource(wavBytes));
    } catch (e) {
      _isPlaying = false;
    }
  }

  Future<void> stop() async {
    try {
      await _player.stop();
    } catch (_) {}
    _isPlaying = false;
  }

  Future<void> dispose() async {
    await stop();
    await _player.dispose();
  }
}
