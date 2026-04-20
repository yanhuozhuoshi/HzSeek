import 'dart:async';
import 'dart:typed_data';
import 'package:record/record.dart';

class AudioService {
  final AudioRecorder _recorder = AudioRecorder();
  StreamSubscription<Uint8List>? _subscription;
  bool _isListening = false;

  static const int sampleRate = 44100;
  static const int numChannels = 1;

  bool get isListening => _isListening;

  Future<bool> hasPermission() async {
    return await _recorder.hasPermission();
  }

  Future<void> startListening(Function(List<double>) onAudioFrame) async {
    if (_isListening) return;

    final hasPerm = await _recorder.hasPermission();
    if (!hasPerm) {
      throw Exception('Microphone permission not granted');
    }

    const config = RecordConfig(
      encoder: AudioEncoder.pcm16bits,
      sampleRate: sampleRate,
      numChannels: numChannels,
    );

    final stream = await _recorder.startStream(config);

    _isListening = true;
    _subscription = stream.listen((Uint8List data) {
      final int16Samples = _recorder.convertBytesToInt16(data);
      final doubleSamples = int16Samples.map((s) => s / 32768.0).toList();
      onAudioFrame(doubleSamples);
    });
  }

  Future<void> stopListening() async {
    if (!_isListening) return;

    await _subscription?.cancel();
    _subscription = null;

    try {
      await _recorder.stop();
    } catch (_) {}

    _isListening = false;
  }

  Future<void> dispose() async {
    await stopListening();
    await _recorder.dispose();
  }
}
