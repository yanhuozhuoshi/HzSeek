// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SEn extends S {
  SEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'HzSeek';

  @override
  String get appSlogan => 'Seek the hertz, find the harmony.';

  @override
  String get appDescription =>
      'Find the exact frequency and achieve perfect tuning';

  @override
  String get permissionTitle => 'Microphone Access Required';

  @override
  String get permissionDesc =>
      'HzSeek needs access to your microphone to detect the pitch of your guitar strings. Without microphone access, the tuner cannot function.';

  @override
  String get permissionDenied =>
      'Microphone permission was permanently denied. Please enable it in app settings.';

  @override
  String get permissionGrant => 'Grant Microphone Access';

  @override
  String get permissionRequesting => 'Requesting…';

  @override
  String get permissionNoAccess =>
      'No permission, no tuning — microphone is essential.';

  @override
  String get openSettings => 'Open Settings';

  @override
  String get onboardingMicTitle => 'Microphone Access';

  @override
  String get onboardingMicDesc =>
      'HzSeek uses your microphone to listen to your guitar and detect the pitch. Please grant microphone permission when prompted.';

  @override
  String get onboardingPlayTitle => 'Play a Single Note';

  @override
  String get onboardingPlayDesc =>
      'Pluck one string at a time. For best results, use your finger or a pick to play a clean, single note without other strings ringing.';

  @override
  String get onboardingGaugeTitle => 'Read the Gauge';

  @override
  String get onboardingGaugeDesc =>
      'The needle shows how far off you are. When the needle is centered in the green zone (±5 cents), your string is in tune. You\'ll also feel a short vibration.';

  @override
  String get onboardingStartTitle => 'Ready to Tune!';

  @override
  String get onboardingStartDesc =>
      'Select a string at the bottom, or enable auto-detection in settings. Let\'s find that perfect pitch!';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get startTuning => 'Start Tuning';

  @override
  String get navTuner => 'Tuner';

  @override
  String get navSettings => 'Settings';

  @override
  String get navMetronome => 'Metronome';

  @override
  String stringLabel(String name) {
    return '$name';
  }

  @override
  String centsDisplay(String cents) {
    return '$cents cents';
  }

  @override
  String hzDisplay(String freq) {
    return '$freq Hz';
  }

  @override
  String get noSignal => '-- Hz';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get settingsThemeMode => 'Theme Mode';

  @override
  String get settingsThemeSystem => 'Follow System';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsTuning => 'Tuning';

  @override
  String get settingsReferenceA4 => 'Reference A4';

  @override
  String get settingsVibration => 'Vibration Feedback';

  @override
  String get settingsVibrationDesc => 'Vibrate when in tune (±5 cents)';

  @override
  String get settingsAutoDetect => 'Auto String Detection';

  @override
  String get settingsAutoDetectDesc =>
      'Automatically detect which string is played';

  @override
  String get settingsAbout => 'About';

  @override
  String get settingsAboutVersion =>
      'v1.0.0\nSeek the hertz, find the harmony.';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get instrumentGuitar => 'Guitar';

  @override
  String get instrumentUkulele => 'Ukulele';

  @override
  String get instrumentSelect => 'Select Instrument';

  @override
  String get presetStandard => 'Standard EADGBE';

  @override
  String get presetDropD => 'Drop D';

  @override
  String get presetOpenG => 'Open G';

  @override
  String get presetDadgad => 'DADGAD';

  @override
  String get presetUkuleleStandard => 'Standard GCEA';

  @override
  String get presetCustom => 'Custom';

  @override
  String get themeModeDialogTitle => 'Theme Mode';

  @override
  String get referenceDialogTitle => 'Reference A4 Frequency';

  @override
  String get languageDialogTitle => 'Select Language';

  @override
  String get languageZh => '简体中文';

  @override
  String get languageEn => 'English';

  @override
  String get strobeMode => 'Strobe Mode';

  @override
  String get gaugeMode => 'Gauge Mode';

  @override
  String get modeSwitch => 'Switch Mode';

  @override
  String get historyTitle => 'Tuning History';

  @override
  String get historyEmpty => 'No tuning records yet';

  @override
  String historyPreset(String name) {
    return 'Preset: $name';
  }

  @override
  String historyAvgDeviation(String deviation) {
    return 'Avg deviation: $deviation cents';
  }

  @override
  String get referenceTone => 'Reference Tone';

  @override
  String get referenceToneStop => 'Stop';

  @override
  String referenceTonePlaying(int freq) {
    return 'Playing ${freq}Hz';
  }

  @override
  String get customTuningTitle => 'Custom Tuning';

  @override
  String get customTuningSave => 'Save Preset';

  @override
  String get customTuningName => 'Preset Name';

  @override
  String customTuningStringFreq(int index) {
    return 'String $index Freq (Hz)';
  }

  @override
  String get customTuningDelete => 'Delete';

  @override
  String get customTuningAdd => 'Add Custom Tuning';

  @override
  String get volumeTooLow => 'Please play louder';

  @override
  String get volumeLabel => 'Volume';

  @override
  String get metronomeTitle => 'Metronome';

  @override
  String get metronomeBpm => 'BPM';

  @override
  String get metronomeStart => 'Start';

  @override
  String get metronomeStop => 'Stop';

  @override
  String get metronomeTimeSignature => 'Time Signature';

  @override
  String get metronomeTime44 => '4/4';

  @override
  String get metronomeTime34 => '3/4';

  @override
  String get metronomeTime68 => '6/8';

  @override
  String get metroTimbre => 'Timbre';

  @override
  String get metroTimbreElectronic => 'Electronic';

  @override
  String get metroTimbreClassic => 'Classic';

  @override
  String get metroTimbreWood => 'Wood';

  @override
  String get metroTimbreDrum => 'Drum Machine';

  @override
  String get metroPresetTitle => 'Beat Presets';

  @override
  String get metroCustomTitle => 'Custom Beat';

  @override
  String get metroCustomAdd => 'Add Custom';

  @override
  String get metroCustomEdit => 'Edit Beat';

  @override
  String get metroCustomName => 'Name';

  @override
  String get metroCustomBeats => 'Beats';

  @override
  String get metroCustomBeatEdit => 'Tap to edit';

  @override
  String get metroBeatAccent => 'Accent';

  @override
  String get metroBeatMedium => 'Medium';

  @override
  String get metroBeatWeak => 'Weak';

  @override
  String get metroBeatMute => 'Mute';

  @override
  String get metroSave => 'Save';

  @override
  String get metroDelete => 'Delete';

  @override
  String get metroTs24 => '2/4';

  @override
  String get metroTs34 => '3/4';

  @override
  String get metroTs44 => '4/4';

  @override
  String get metroTs54 => '5/4';

  @override
  String get metroTs68 => '6/8';

  @override
  String get metroTs78 => '7/8';

  @override
  String get metroTs98 => '9/8';

  @override
  String get metroTs128 => '12/8';

  @override
  String get metroWaltz => 'Waltz';

  @override
  String get metroMarch => 'March';

  @override
  String get metroSamba => 'Samba';

  @override
  String get metroRumba => 'Rumba';

  @override
  String get metroTs24Desc => 'March style, clear rhythm';

  @override
  String get metroTs34Desc => 'Waltz style, elegant swing';

  @override
  String get metroTs44Desc => 'Most common pop/rock beat';

  @override
  String get metroTs54Desc => 'Odd meter, progressive rock';

  @override
  String get metroTs68Desc => 'Compound time, romantic flow';

  @override
  String get metroTs78Desc => 'Irregular meter, driving tension';

  @override
  String get metroTs98Desc => '3 triplet groups, flowing';

  @override
  String get metroTs128Desc => '4 triplet groups, blues ballad';

  @override
  String get metroWaltzDesc => 'Viennese waltz, elegant flow';

  @override
  String get metroMarchDesc => 'Military march, powerful beat';

  @override
  String get metroSambaDesc => 'Upbeat, syncopated groove';

  @override
  String get metroRumbaDesc => 'Rumba dance, slow and sensual';

  @override
  String get themeSettings => 'Theme Settings';

  @override
  String get tunerSettings => 'Tuner Settings';

  @override
  String get languageSettings => 'Language Settings';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeFreshGreen => 'Fresh Green';

  @override
  String get themeNoblePurple => 'Noble Purple';

  @override
  String get themeCandyPink => 'Candy Pink';

  @override
  String get themeCustom => 'Custom';

  @override
  String get customThemeTitle => 'Custom Theme';

  @override
  String get customThemePickPrimary => 'Pick Primary Color';

  @override
  String get previewEffect => 'Preview';

  @override
  String get previewBg => 'Background';

  @override
  String get previewPrimary => 'Primary';

  @override
  String get previewAccent => 'Accent';

  @override
  String get previewText => 'Text';

  @override
  String get previewGlass => 'Glass';

  @override
  String get applyCustomTheme => 'Apply Custom Theme';

  @override
  String get selectA4Freq => 'Select A4 Frequency';

  @override
  String get confirm => 'Confirm';

  @override
  String get cancel => 'Cancel';

  @override
  String get historyClearAll => 'Clear All';

  @override
  String get historyClearConfirm =>
      'Are you sure you want to delete all tuning records?';
}
