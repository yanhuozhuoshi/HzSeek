import 'dart:async';
import '../models/metronome_preset.dart';
import '../services/metronome_audio_manager.dart';

class MetronomeEngine {
  final MetronomeAudioManager _audioManager = MetronomeAudioManager();

  int _bpm = 120;
  List<BeatType> _beatPattern = MetronomePreset.presets[2].beats;
  bool _isPlaying = false;
  int _currentBeat = -1;
  Timer? _timer;
  Stopwatch? _stopwatch;

  void Function(int currentBeat)? onBeat;
  void Function()? onStopped;

  int get bpm => _bpm;
  bool get isPlaying => _isPlaying;
  int get currentBeat => _currentBeat;
  List<BeatType> get beatPattern => _beatPattern;
  int get beatsPerMeasure => _beatPattern.length;
  MetronomeAudioManager get audioManager => _audioManager;

  Duration get _beatDuration => Duration(microseconds: (60000000 / _bpm).round());

  void init() {
    _audioManager.init();
  }

  void setBpm(int bpm) {
    _bpm = bpm.clamp(40, 220);
    if (_isPlaying) _scheduleNextBeat();
  }

  void setBeatPattern(List<BeatType> pattern) {
    _beatPattern = pattern;
    if (_currentBeat >= _beatPattern.length) {
      _currentBeat = 0;
    }
  }

  void setTimbre(MetronomeTimbre timbre) {
    _audioManager.setTimbre(timbre);
  }

  void start() {
    if (_isPlaying) return;
    _isPlaying = true;
    _currentBeat = 0;
    _stopwatch = Stopwatch()..start();
    _playCurrentBeat();
    _scheduleNextBeat();
  }

  void stop() {
    _isPlaying = false;
    _timer?.cancel();
    _timer = null;
    _stopwatch?.stop();
    _audioManager.playBeat(BeatType.mute);
    _currentBeat = -1;
    onStopped?.call();
  }

  void _playCurrentBeat() {
    if (!_isPlaying || _currentBeat < 0 || _currentBeat >= _beatPattern.length) return;
    final beatType = _beatPattern[_currentBeat];
    _audioManager.playBeat(beatType);
    onBeat?.call(_currentBeat);
  }

  void _scheduleNextBeat() {
    _timer?.cancel();
    final elapsed = _stopwatch?.elapsedMilliseconds ?? 0;
    final intervalMs = _beatDuration.inMilliseconds;
    final drift = elapsed % intervalMs;
    final nextDelay = intervalMs - drift;

    _timer = Timer(Duration(milliseconds: nextDelay), () {
      if (!_isPlaying) return;
      _stopwatch?.stop();
      _stopwatch = Stopwatch()..start();
      _currentBeat = (_currentBeat + 1) % _beatPattern.length;
      _playCurrentBeat();
      _scheduleNextBeat();
    });
  }

  Future<void> dispose() async {
    stop();
    await _audioManager.dispose();
  }
}
