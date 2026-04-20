import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/audio_service.dart';
import '../services/pitch_detector.dart';
import '../providers/tuner_provider.dart';

class AudioProcessor {
  final AudioService _audioService = AudioService();
  final PitchDetector _pitchDetector = PitchDetector();
  StreamSubscription? _subscription;
  bool _isRunning = false;

  bool get isRunning => _isRunning;

  Future<void> start(WidgetRef ref) async {
    if (_isRunning) return;

    await _audioService.startListening((List<double> audioFrame) {
      if (!_isRunning) return;

      final frequency = _pitchDetector.detectPitch(audioFrame);
      ref.read(tunerProvider.notifier).updatePitch(frequency);
    });

    _isRunning = true;
  }

  Future<void> stop() async {
    if (!_isRunning) return;
    _isRunning = false;
    await _subscription?.cancel();
    _subscription = null;
    await _audioService.stopListening();
  }

  Future<void> dispose() async {
    await stop();
    await _audioService.dispose();
  }
}

final audioProcessorProvider = Provider<AudioProcessor>((ref) {
  final processor = AudioProcessor();
  ref.onDispose(() {
    processor.dispose();
  });
  return processor;
});
