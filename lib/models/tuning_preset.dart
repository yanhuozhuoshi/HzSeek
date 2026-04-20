enum InstrumentType { guitar, ukulele }

class GuitarString {
  final int index;
  final String nameKey;
  final String note;
  final double frequency;

  const GuitarString({
    required this.index,
    required this.nameKey,
    required this.note,
    required this.frequency,
  });
}

class TuningPreset {
  final String id;
  final String nameKey;
  final InstrumentType instrumentType;
  final List<GuitarString> strings;

  const TuningPreset({
    required this.id,
    required this.nameKey,
    required this.instrumentType,
    required this.strings,
  });

  static const double standardA4 = 440.0;

  static List<GuitarString> _standardStrings(double a4) {
    final ratio = a4 / 440.0;
    return [
      GuitarString(index: 0, nameKey: '1弦', note: 'E4', frequency: 329.63 * ratio),
      GuitarString(index: 1, nameKey: '2弦', note: 'B3', frequency: 246.94 * ratio),
      GuitarString(index: 2, nameKey: '3弦', note: 'G3', frequency: 196.00 * ratio),
      GuitarString(index: 3, nameKey: '4弦', note: 'D3', frequency: 146.83 * ratio),
      GuitarString(index: 4, nameKey: '5弦', note: 'A2', frequency: 110.00 * ratio),
      GuitarString(index: 5, nameKey: '6弦', note: 'E2', frequency: 82.41 * ratio),
    ];
  }

  static TuningPreset standard({double a4 = 440.0}) {
    return TuningPreset(
      id: 'standard',
      nameKey: 'presetStandard',
      instrumentType: InstrumentType.guitar,
      strings: _standardStrings(a4),
    );
  }

  static TuningPreset dropD({double a4 = 440.0}) {
    final ratio = a4 / 440.0;
    final strings = _standardStrings(a4);
    return TuningPreset(
      id: 'drop_d',
      nameKey: 'presetDropD',
      instrumentType: InstrumentType.guitar,
      strings: [
        ...strings.sublist(0, 5),
        GuitarString(index: 5, nameKey: '6弦', note: 'D2', frequency: 73.42 * ratio),
      ],
    );
  }

  static TuningPreset openG({double a4 = 440.0}) {
    final ratio = a4 / 440.0;
    return TuningPreset(
      id: 'open_g',
      nameKey: 'presetOpenG',
      instrumentType: InstrumentType.guitar,
      strings: [
        GuitarString(index: 0, nameKey: '1弦', note: 'D4', frequency: 293.66 * ratio),
        GuitarString(index: 1, nameKey: '2弦', note: 'B3', frequency: 246.94 * ratio),
        GuitarString(index: 2, nameKey: '3弦', note: 'G3', frequency: 196.00 * ratio),
        GuitarString(index: 3, nameKey: '4弦', note: 'D3', frequency: 146.83 * ratio),
        GuitarString(index: 4, nameKey: '5弦', note: 'G2', frequency: 98.00 * ratio),
        GuitarString(index: 5, nameKey: '6弦', note: 'D2', frequency: 73.42 * ratio),
      ],
    );
  }

  static TuningPreset dadgad({double a4 = 440.0}) {
    final ratio = a4 / 440.0;
    return TuningPreset(
      id: 'dadgad',
      nameKey: 'presetDadgad',
      instrumentType: InstrumentType.guitar,
      strings: [
        GuitarString(index: 0, nameKey: '1弦', note: 'D4', frequency: 293.66 * ratio),
        GuitarString(index: 1, nameKey: '2弦', note: 'A3', frequency: 220.00 * ratio),
        GuitarString(index: 2, nameKey: '3弦', note: 'G3', frequency: 196.00 * ratio),
        GuitarString(index: 3, nameKey: '4弦', note: 'D3', frequency: 146.83 * ratio),
        GuitarString(index: 4, nameKey: '5弦', note: 'A2', frequency: 110.00 * ratio),
        GuitarString(index: 5, nameKey: '6弦', note: 'D2', frequency: 73.42 * ratio),
      ],
    );
  }

  static TuningPreset ukuleleStandard({double a4 = 440.0}) {
    final ratio = a4 / 440.0;
    return TuningPreset(
      id: 'ukulele_standard',
      nameKey: 'presetUkuleleStandard',
      instrumentType: InstrumentType.ukulele,
      strings: [
        GuitarString(index: 0, nameKey: '1弦', note: 'A4', frequency: 440.00 * ratio),
        GuitarString(index: 1, nameKey: '2弦', note: 'E4', frequency: 329.63 * ratio),
        GuitarString(index: 2, nameKey: '3弦', note: 'C4', frequency: 261.63 * ratio),
        GuitarString(index: 3, nameKey: '4弦', note: 'G4', frequency: 392.00 * ratio),
      ],
    );
  }

  static List<TuningPreset> allPresets({double a4 = 440.0}) {
    return [
      standard(a4: a4),
      dropD(a4: a4),
      openG(a4: a4),
      dadgad(a4: a4),
      ukuleleStandard(a4: a4),
    ];
  }

  static List<TuningPreset> guitarPresets({double a4 = 440.0}) {
    return [
      standard(a4: a4),
      dropD(a4: a4),
      openG(a4: a4),
      dadgad(a4: a4),
    ];
  }

  static List<TuningPreset> ukulelePresets({double a4 = 440.0}) {
    return [ukuleleStandard(a4: a4)];
  }
}
