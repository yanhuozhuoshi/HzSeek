# HzSeek - Guitar Tuner

<p align="center">
  <strong>Seek the hertz, find the harmony.</strong><br>
  A precision, ad-free Flutter guitar tuner app
</p>

---

## Introduction

HzSeek is a cross-platform guitar tuner app built with Flutter, supporting both Android and iOS. It captures audio in real-time via the device microphone and uses the YIN autocorrelation algorithm for high-precision pitch detection, helping guitar enthusiasts achieve perfect tuning anytime, anywhere.

Core philosophy: **Free, clean, precise, and feature-rich**.

## Features

### 🎸 Core Tuning

- **Real-time pitch detection**: YIN algorithm with ±1 cent accuracy
- **Analog gauge display**: Intuitive circular dial showing cent deviation — left for flat, right for sharp
- **Strobe mode**: Strobe stops when in tune, rotates when off-pitch
- **Vibration feedback**: Phone vibrates when pitch enters the sweet spot (±5 cents)
- **Auto string detection**: Intelligently identifies which string is being played

### 🎵 Tuning Modes

- **Standard guitar tuning**: E2 A2 D3 G3 B3 E4
- **Alternate tuning presets**: Drop D, Open G, DADGAD, and more
- **Ukulele support**: Standard GCEA tuning
- **Custom tuning**: Manually set target frequency per string and save as custom preset
- **Reference tone playback**: Karplus-Strong algorithm synthesizes realistic guitar reference tones

### 🥁 Metronome

- **BPM control**: 40–220 BPM with Tap Tempo support
- **12 preset beat patterns**: 2/4, 3/4, 4/4, 5/4, 6/8, 7/8, 9/8, 12/8, Waltz, March, Samba, Rumba
- **Custom beats**: 1–16 beats per measure, each beat configurable as accent/medium/weak/mute
- **4 timbre options**:
  - **Electronic**: 2000Hz/1500Hz/1000Hz pure sine wave pulses
  - **Classic**: Simulates Wittner mechanical metronome, clean and precise
  - **Wood**: Noise burst + inharmonic resonance, natural woody tone
  - **Drum Machine**: Kick/Snare/Hi-hat synthesis, 808-style groove
- **Pendulum animation**: Swings in sync with the beat

### 🎨 Theme System

- **7 glassmorphism themes**: Light, Dark, Fresh Green, Noble Purple, Candy Pink, Custom
- **Custom theme**: HSL color picker for freely customizing the accent color
- **BackdropFilter glass effects**: Consistent visual style throughout the app

### 📊 More Features

- **Tuning history**: Records timestamp and per-string deviation for each session
- **A4 reference frequency**: Adjustable from 430–450 Hz (default 440Hz)
- **Bilingual (ZH/EN)**: Full internationalization support
- **Onboarding guide**: Permission explanation and usage tutorial for first-time users

## Tech Stack

| Category | Technology | Description |
|:---|:---|:---|
| Cross-platform | Flutter 3.x | Single codebase for iOS & Android |
| Language | Dart | Flutter's official language |
| State Management | Riverpod v3 | Notifier/NotifierProvider pattern |
| Audio Capture | record ^6.0.0 | Microphone PCM 16-bit audio stream |
| Pitch Detection | YIN algorithm (Dart) | Autocorrelation-based high-precision F0 detection |
| Audio Playback | audioplayers ^6.1.0 | Reference tones and metronome sounds |
| Local Storage | shared_preferences | Persist settings, custom tunings, and themes |
| Vibration | vibration ^3.1.8 | Cross-platform haptic feedback |
| Permissions | permission_handler ^12.0.1 | Microphone permission requests |
| i18n | flutter_localizations + intl | Chinese & English support |
| Theming | ThemeExtension\<CustomColors\> | Glassmorphism custom color system |

## Getting Started

### Prerequisites

- Flutter SDK >= 3.x (latest stable recommended)
- Dart SDK >= 3.11.4
- Android Studio / VS Code
- Android SDK (API 26+)
- Xcode 15+ (for iOS builds)

### Install & Run

```bash
# 1. Clone the repository
git clone <repository-url>
cd GuitarTuner/HzSeek

# 2. Install dependencies
flutter pub get

# 3. Generate localization code
flutter gen-l10n

# 4. Run in debug mode
flutter run

# 5. Build Android APK (Release)
flutter build apk --release

# 6. Build iOS (requires macOS + Xcode)
flutter build ios --release
```

### Project Structure

```
lib/
├── l10n/                  # Internationalization (app_zh.arb, app_en.arb)
├── models/                # Data models
│   ├── metronome_preset.dart   # Metronome presets & custom patterns
│   ├── tuning_preset.dart      # Tuning presets
│   └── tuning_record.dart      # Tuning history records
├── pages/                 # Pages
│   ├── tuner_page.dart         # Main tuner page
│   ├── metronome_page.dart     # Metronome page
│   ├── settings_page.dart      # Settings page
│   ├── history_page.dart       # History page
│   ├── custom_tuning_page.dart # Custom tuning page
│   ├── onboarding_page.dart    # Onboarding page
│   └── permission_page.dart    # Permission request page
├── providers/             # Riverpod state management
│   ├── tuner_provider.dart     # Tuner state
│   ├── metronome_provider.dart # Metronome state
│   ├── settings_provider.dart  # Settings state
│   ├── history_provider.dart   # History state
│   ├── custom_tuning_provider.dart
│   └── audio_processor_provider.dart
├── services/              # Business services
│   ├── audio_service.dart           # Audio capture service
│   ├── pitch_detector.dart          # YIN pitch detection
│   ├── reference_tone_service.dart  # Reference tone (Karplus-Strong)
│   ├── metronome_engine.dart        # Metronome engine
│   └── metronome_audio_manager.dart # Metronome timbre manager
├── theme/                 # Theming
│   └── app_themes.dart         # Glassmorphism theme system (7 presets + custom)
├── widgets/               # Shared widgets
│   ├── glassmorphic_container.dart # Glassmorphic container
│   ├── tuner_gauge.dart            # Tuner gauge
│   └── strobe_display.dart         # Strobe display
└── main.dart              # App entry point
```

## Configuration

### Android Signing

For release builds, create a `key.properties` file in the `android/` directory:

```properties
storePassword=your_keystore_password
keyPassword=your_key_password
keyAlias=upload
storeFile=/path/to/your/upload-keystore.jks
```

### App Icon & Splash Screen

- Icon config: `flutter_launcher_icons` section in `pubspec.yaml`
- Splash config: `flutter_native_splash` section in `pubspec.yaml`
- Icon assets: `assets/icons/`

### Internationalization

- Chinese: `lib/l10n/app_zh.arb`
- English: `lib/l10n/app_en.arb`
- Generate code: `flutter gen-l10n`

## Usage

### Tuning

1. Open the app and grant microphone permission
2. Select a tuning mode (standard / alternate / custom)
3. Pluck the string you want to tune and observe the gauge
4. Needle left = flat, needle right = sharp, center = in tune
5. The gauge turns green and vibrates when the pitch is accurate

<p align="center">
  <img src="document/images/1.jpg" width="30%" alt="Tuner main screen">
  <img src="document/images/2.jpg" width="30%" alt="Tuning - flat">
  <img src="document/images/3.jpg" width="30%" alt="Tuning - in tune">
</p>

### Reference Tone

- Tap a string button to automatically play its reference tone (realistic guitar timbre)
- Tap the reference tone button to manually play/stop the reference tone

<p align="center">
  <img src="document/images/1.jpg" width="30%" alt="Reference tone playback">
</p>


### Metronome

1. Switch to the metronome page
2. Adjust the BPM (40–220)
3. Select a timbre (Electronic / Classic / Wood / Drum Machine)
4. Choose a preset beat pattern or create a custom one
5. Tap the play button to start

<p align="center">
  <img src="document/images/4.jpg" width="30%">
  <img src="document/images/5.jpg" width="30%" >selection">
</p>
<p align="center">
  <img src="document/images/6.jpg" width="30%" alt="Metronome main screen">
  <img src="document/images/7.jpg" width="30%" alt="Metronome - timbre selection">
  <img src="document/images/8.jpg" width="30%" alt="Metronome - preset selection">
</p>


### Settings & Themes

- Multiple glassmorphism theme presets
- Custom accent color via HSL picker
- A4 reference frequency adjustment

<p align="center">
  <img src="document/images/9.jpg" width="30%" alt="Settings page">
  <img src="document/images/10.jpg" width="30%" alt="Theme selection">
  <img src="document/images/11.jpg" width="30%" alt="Custom theme">
</p>

## Non-Functional Requirements

| Metric | Target |
|:---|:---|
| Pitch detection latency | ≤ 30ms |
| Detection accuracy | ±1 cent (quiet environment) |
| Lowest detectable pitch | E2 (82.41Hz) |
| CPU usage | ≤ 15% average |
| Memory usage | ≤ 80MB |
| Android compatibility | Android 8.0 (API 26)+ |
| iOS compatibility | iOS 13+ |

## Contributing

Contributions are welcome! Please follow this process:

1. Fork this repository
2. Create a feature branch: `git checkout -b feature/your-feature`
3. Commit your changes: `git commit -m 'Add some feature'`
4. Push the branch: `git push origin feature/your-feature`
5. Submit a Pull Request

### Code Guidelines

- Follow the official Dart style guide
- Run `flutter analyze` and ensure no warnings
- Add corresponding i18n strings (both Chinese and English) for new features
- Keep consistent with the existing code style

## License

This project is licensed under the [MIT License](https://opensource.org/licenses/MIT).

## Acknowledgments / Related Projects

- [pitch_detector_dart](https://github.com/techpotatoes/pitch_detector_dart) — YIN algorithm Dart implementation reference
- [record](https://pub.dev/packages/record) — Flutter audio recording plugin
- [audioplayers](https://pub.dev/packages/audioplayers) — Flutter audio playback plugin
- [Riverpod](https://riverpod.dev/) — Flutter state management framework
- [freesound.org](https://freesound.org/) — Metronome reference sound source (unfa — Metronome pulses)
