class TuningRecord {
  final String id;
  final DateTime timestamp;
  final String presetId;
  final String presetName;
  final List<double> deviations;
  final int durationSec;

  const TuningRecord({
    required this.id,
    required this.timestamp,
    required this.presetId,
    required this.presetName,
    required this.deviations,
    required this.durationSec,
  });

  double get averageDeviation {
    if (deviations.isEmpty) return 0.0;
    return deviations.reduce((a, b) => a + b.abs()) / deviations.length;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'timestamp': timestamp.toIso8601String(),
      'presetId': presetId,
      'presetName': presetName,
      'deviations': deviations,
      'durationSec': durationSec,
    };
  }

  factory TuningRecord.fromJson(Map<String, dynamic> json) {
    return TuningRecord(
      id: json['id'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      presetId: json['presetId'] as String,
      presetName: json['presetName'] as String,
      deviations: (json['deviations'] as List).cast<double>(),
      durationSec: json['durationSec'] as int,
    );
  }
}
