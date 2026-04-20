import 'dart:convert';

enum BeatType { accent, medium, weak, mute }

enum MetronomeTimbre { electronic, classic, wood, drum }

class MetronomePreset {
  final String id;
  final String nameKey;
  final List<BeatType> beats;
  final String descriptionKey;

  const MetronomePreset({
    required this.id,
    required this.nameKey,
    required this.beats,
    required this.descriptionKey,
  });

  int get beatsPerMeasure => beats.length;

  static const List<MetronomePreset> presets = [
    MetronomePreset(id: 'ts24', nameKey: 'metroTs24', beats: [BeatType.accent, BeatType.weak], descriptionKey: 'metroTs24Desc'),
    MetronomePreset(id: 'ts34', nameKey: 'metroTs34', beats: [BeatType.accent, BeatType.weak, BeatType.weak], descriptionKey: 'metroTs34Desc'),
    MetronomePreset(id: 'ts44', nameKey: 'metroTs44', beats: [BeatType.accent, BeatType.weak, BeatType.medium, BeatType.weak], descriptionKey: 'metroTs44Desc'),
    MetronomePreset(id: 'ts54', nameKey: 'metroTs54', beats: [BeatType.accent, BeatType.weak, BeatType.medium, BeatType.weak, BeatType.weak], descriptionKey: 'metroTs54Desc'),
    MetronomePreset(id: 'ts68', nameKey: 'metroTs68', beats: [BeatType.accent, BeatType.weak, BeatType.weak, BeatType.medium, BeatType.weak, BeatType.weak], descriptionKey: 'metroTs68Desc'),
    MetronomePreset(id: 'ts78', nameKey: 'metroTs78', beats: [BeatType.accent, BeatType.weak, BeatType.weak, BeatType.medium, BeatType.weak, BeatType.weak, BeatType.weak], descriptionKey: 'metroTs78Desc'),
    MetronomePreset(id: 'ts98', nameKey: 'metroTs98', beats: [BeatType.accent, BeatType.weak, BeatType.weak, BeatType.medium, BeatType.weak, BeatType.weak, BeatType.medium, BeatType.weak, BeatType.weak], descriptionKey: 'metroTs98Desc'),
    MetronomePreset(id: 'ts128', nameKey: 'metroTs128', beats: [BeatType.accent, BeatType.weak, BeatType.weak, BeatType.medium, BeatType.weak, BeatType.weak, BeatType.medium, BeatType.weak, BeatType.weak, BeatType.medium, BeatType.weak, BeatType.weak], descriptionKey: 'metroTs128Desc'),
    MetronomePreset(id: 'waltz', nameKey: 'metroWaltz', beats: [BeatType.accent, BeatType.weak, BeatType.weak], descriptionKey: 'metroWaltzDesc'),
    MetronomePreset(id: 'march', nameKey: 'metroMarch', beats: [BeatType.accent, BeatType.weak, BeatType.medium, BeatType.weak], descriptionKey: 'metroMarchDesc'),
    MetronomePreset(id: 'samba', nameKey: 'metroSamba', beats: [BeatType.accent, BeatType.weak, BeatType.accent, BeatType.weak], descriptionKey: 'metroSambaDesc'),
    MetronomePreset(id: 'rumba', nameKey: 'metroRumba', beats: [BeatType.weak, BeatType.weak, BeatType.weak, BeatType.accent], descriptionKey: 'metroRumbaDesc'),
  ];
}

class CustomPattern {
  final String id;
  final String name;
  final List<BeatType> beats;

  const CustomPattern({
    required this.id,
    required this.name,
    required this.beats,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'beats': beats.map((b) => b.index).toList(),
      };

  factory CustomPattern.fromJson(Map<String, dynamic> json) => CustomPattern(
        id: json['id'] as String,
        name: json['name'] as String,
        beats: (json['beats'] as List).map((i) => BeatType.values[i as int]).toList(),
      );

  static String encodeList(List<CustomPattern> patterns) =>
      jsonEncode(patterns.map((p) => p.toJson()).toList());

  static List<CustomPattern> decodeList(String json) {
    final list = jsonDecode(json) as List;
    return list.map((e) => CustomPattern.fromJson(e as Map<String, dynamic>)).toList();
  }
}
