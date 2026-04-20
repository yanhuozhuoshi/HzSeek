import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of S
/// returned by `S.of(context)`.
///
/// Applications need to include `S.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: S.localizationsDelegates,
///   supportedLocales: S.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the S.supportedLocales
/// property.
abstract class S {
  S(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static S? of(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  static const LocalizationsDelegate<S> delegate = _SDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('zh'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In zh, this message translates to:
  /// **'HzSeek'**
  String get appName;

  /// No description provided for @appSlogan.
  ///
  /// In zh, this message translates to:
  /// **'寻频，寻静'**
  String get appSlogan;

  /// No description provided for @appDescription.
  ///
  /// In zh, this message translates to:
  /// **'寻找那个精确的赫兹数值'**
  String get appDescription;

  /// No description provided for @permissionTitle.
  ///
  /// In zh, this message translates to:
  /// **'需要麦克风权限'**
  String get permissionTitle;

  /// No description provided for @permissionDesc.
  ///
  /// In zh, this message translates to:
  /// **'HzSeek 需要访问您的麦克风来检测吉他弦的音高。没有麦克风权限，调音器无法工作。'**
  String get permissionDesc;

  /// No description provided for @permissionDenied.
  ///
  /// In zh, this message translates to:
  /// **'麦克风权限已被永久拒绝，请在应用设置中手动开启。'**
  String get permissionDenied;

  /// No description provided for @permissionGrant.
  ///
  /// In zh, this message translates to:
  /// **'授权麦克风'**
  String get permissionGrant;

  /// No description provided for @permissionRequesting.
  ///
  /// In zh, this message translates to:
  /// **'请求中…'**
  String get permissionRequesting;

  /// No description provided for @permissionNoAccess.
  ///
  /// In zh, this message translates to:
  /// **'无权限则无法调音——麦克风是必需的。'**
  String get permissionNoAccess;

  /// No description provided for @openSettings.
  ///
  /// In zh, this message translates to:
  /// **'打开设置'**
  String get openSettings;

  /// No description provided for @onboardingMicTitle.
  ///
  /// In zh, this message translates to:
  /// **'麦克风权限'**
  String get onboardingMicTitle;

  /// No description provided for @onboardingMicDesc.
  ///
  /// In zh, this message translates to:
  /// **'HzSeek 使用麦克风来聆听您的吉他并检测音高。请在弹窗中授权麦克风权限。'**
  String get onboardingMicDesc;

  /// No description provided for @onboardingPlayTitle.
  ///
  /// In zh, this message translates to:
  /// **'弹奏单音'**
  String get onboardingPlayTitle;

  /// No description provided for @onboardingPlayDesc.
  ///
  /// In zh, this message translates to:
  /// **'每次只拨动一根弦。为获得最佳效果，请用手指或拨片弹奏干净的单音，避免其他弦同时发声。'**
  String get onboardingPlayDesc;

  /// No description provided for @onboardingGaugeTitle.
  ///
  /// In zh, this message translates to:
  /// **'读取表盘'**
  String get onboardingGaugeTitle;

  /// No description provided for @onboardingGaugeDesc.
  ///
  /// In zh, this message translates to:
  /// **'指针显示您的偏差。当指针居中在绿色区域（±5音分）时，表示弦已调准。您还会感受到短促的振动。'**
  String get onboardingGaugeDesc;

  /// No description provided for @onboardingStartTitle.
  ///
  /// In zh, this message translates to:
  /// **'准备调音！'**
  String get onboardingStartTitle;

  /// No description provided for @onboardingStartDesc.
  ///
  /// In zh, this message translates to:
  /// **'在底部选择一根弦，或在设置中启用自动检测。让我们找到完美的音准！'**
  String get onboardingStartDesc;

  /// No description provided for @skip.
  ///
  /// In zh, this message translates to:
  /// **'跳过'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In zh, this message translates to:
  /// **'下一步'**
  String get next;

  /// No description provided for @startTuning.
  ///
  /// In zh, this message translates to:
  /// **'开始调音'**
  String get startTuning;

  /// No description provided for @navTuner.
  ///
  /// In zh, this message translates to:
  /// **'调音'**
  String get navTuner;

  /// No description provided for @navSettings.
  ///
  /// In zh, this message translates to:
  /// **'设置'**
  String get navSettings;

  /// No description provided for @navMetronome.
  ///
  /// In zh, this message translates to:
  /// **'节拍器'**
  String get navMetronome;

  /// No description provided for @stringLabel.
  ///
  /// In zh, this message translates to:
  /// **'{name}'**
  String stringLabel(String name);

  /// No description provided for @centsDisplay.
  ///
  /// In zh, this message translates to:
  /// **'{cents} 音分'**
  String centsDisplay(String cents);

  /// No description provided for @hzDisplay.
  ///
  /// In zh, this message translates to:
  /// **'{freq} Hz'**
  String hzDisplay(String freq);

  /// No description provided for @noSignal.
  ///
  /// In zh, this message translates to:
  /// **'-- Hz'**
  String get noSignal;

  /// No description provided for @settingsTitle.
  ///
  /// In zh, this message translates to:
  /// **'设置'**
  String get settingsTitle;

  /// No description provided for @settingsTheme.
  ///
  /// In zh, this message translates to:
  /// **'主题'**
  String get settingsTheme;

  /// No description provided for @settingsThemeMode.
  ///
  /// In zh, this message translates to:
  /// **'主题模式'**
  String get settingsThemeMode;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In zh, this message translates to:
  /// **'跟随系统'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In zh, this message translates to:
  /// **'浅色'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In zh, this message translates to:
  /// **'深色'**
  String get settingsThemeDark;

  /// No description provided for @settingsTuning.
  ///
  /// In zh, this message translates to:
  /// **'调音'**
  String get settingsTuning;

  /// No description provided for @settingsReferenceA4.
  ///
  /// In zh, this message translates to:
  /// **'参考音 A4'**
  String get settingsReferenceA4;

  /// No description provided for @settingsVibration.
  ///
  /// In zh, this message translates to:
  /// **'振动反馈'**
  String get settingsVibration;

  /// No description provided for @settingsVibrationDesc.
  ///
  /// In zh, this message translates to:
  /// **'调准时振动（±5音分）'**
  String get settingsVibrationDesc;

  /// No description provided for @settingsAutoDetect.
  ///
  /// In zh, this message translates to:
  /// **'自动弦识别'**
  String get settingsAutoDetect;

  /// No description provided for @settingsAutoDetectDesc.
  ///
  /// In zh, this message translates to:
  /// **'自动检测弹奏的是哪根弦'**
  String get settingsAutoDetectDesc;

  /// No description provided for @settingsAbout.
  ///
  /// In zh, this message translates to:
  /// **'关于'**
  String get settingsAbout;

  /// No description provided for @settingsAboutVersion.
  ///
  /// In zh, this message translates to:
  /// **'v1.0.0\n寻频，寻静。'**
  String get settingsAboutVersion;

  /// No description provided for @settingsLanguage.
  ///
  /// In zh, this message translates to:
  /// **'语言'**
  String get settingsLanguage;

  /// No description provided for @instrumentGuitar.
  ///
  /// In zh, this message translates to:
  /// **'吉他'**
  String get instrumentGuitar;

  /// No description provided for @instrumentUkulele.
  ///
  /// In zh, this message translates to:
  /// **'尤克里里'**
  String get instrumentUkulele;

  /// No description provided for @instrumentSelect.
  ///
  /// In zh, this message translates to:
  /// **'选择乐器'**
  String get instrumentSelect;

  /// No description provided for @presetStandard.
  ///
  /// In zh, this message translates to:
  /// **'标准 EADGBE'**
  String get presetStandard;

  /// No description provided for @presetDropD.
  ///
  /// In zh, this message translates to:
  /// **'Drop D'**
  String get presetDropD;

  /// No description provided for @presetOpenG.
  ///
  /// In zh, this message translates to:
  /// **'Open G'**
  String get presetOpenG;

  /// No description provided for @presetDadgad.
  ///
  /// In zh, this message translates to:
  /// **'DADGAD'**
  String get presetDadgad;

  /// No description provided for @presetUkuleleStandard.
  ///
  /// In zh, this message translates to:
  /// **'标准 GCEA'**
  String get presetUkuleleStandard;

  /// No description provided for @presetCustom.
  ///
  /// In zh, this message translates to:
  /// **'自定义'**
  String get presetCustom;

  /// No description provided for @themeModeDialogTitle.
  ///
  /// In zh, this message translates to:
  /// **'主题模式'**
  String get themeModeDialogTitle;

  /// No description provided for @referenceDialogTitle.
  ///
  /// In zh, this message translates to:
  /// **'参考音 A4 频率'**
  String get referenceDialogTitle;

  /// No description provided for @languageDialogTitle.
  ///
  /// In zh, this message translates to:
  /// **'选择语言'**
  String get languageDialogTitle;

  /// No description provided for @languageZh.
  ///
  /// In zh, this message translates to:
  /// **'简体中文'**
  String get languageZh;

  /// No description provided for @languageEn.
  ///
  /// In zh, this message translates to:
  /// **'English'**
  String get languageEn;

  /// No description provided for @strobeMode.
  ///
  /// In zh, this message translates to:
  /// **'频闪模式'**
  String get strobeMode;

  /// No description provided for @gaugeMode.
  ///
  /// In zh, this message translates to:
  /// **'指针模式'**
  String get gaugeMode;

  /// No description provided for @modeSwitch.
  ///
  /// In zh, this message translates to:
  /// **'切换模式'**
  String get modeSwitch;

  /// No description provided for @historyTitle.
  ///
  /// In zh, this message translates to:
  /// **'调音记录'**
  String get historyTitle;

  /// No description provided for @historyEmpty.
  ///
  /// In zh, this message translates to:
  /// **'暂无调音记录'**
  String get historyEmpty;

  /// No description provided for @historyPreset.
  ///
  /// In zh, this message translates to:
  /// **'预设：{name}'**
  String historyPreset(String name);

  /// No description provided for @historyAvgDeviation.
  ///
  /// In zh, this message translates to:
  /// **'平均偏差：{deviation} 音分'**
  String historyAvgDeviation(String deviation);

  /// No description provided for @referenceTone.
  ///
  /// In zh, this message translates to:
  /// **'参考音'**
  String get referenceTone;

  /// No description provided for @referenceToneStop.
  ///
  /// In zh, this message translates to:
  /// **'停止'**
  String get referenceToneStop;

  /// No description provided for @referenceTonePlaying.
  ///
  /// In zh, this message translates to:
  /// **'正在播放 {freq}Hz'**
  String referenceTonePlaying(int freq);

  /// No description provided for @customTuningTitle.
  ///
  /// In zh, this message translates to:
  /// **'自定义调弦'**
  String get customTuningTitle;

  /// No description provided for @customTuningSave.
  ///
  /// In zh, this message translates to:
  /// **'保存预设'**
  String get customTuningSave;

  /// No description provided for @customTuningName.
  ///
  /// In zh, this message translates to:
  /// **'预设名称'**
  String get customTuningName;

  /// No description provided for @customTuningStringFreq.
  ///
  /// In zh, this message translates to:
  /// **'{index}弦频率 (Hz)'**
  String customTuningStringFreq(int index);

  /// No description provided for @customTuningDelete.
  ///
  /// In zh, this message translates to:
  /// **'删除'**
  String get customTuningDelete;

  /// No description provided for @customTuningAdd.
  ///
  /// In zh, this message translates to:
  /// **'添加自定义调弦'**
  String get customTuningAdd;

  /// No description provided for @volumeTooLow.
  ///
  /// In zh, this message translates to:
  /// **'请增大弹奏音量'**
  String get volumeTooLow;

  /// No description provided for @volumeLabel.
  ///
  /// In zh, this message translates to:
  /// **'音量'**
  String get volumeLabel;

  /// No description provided for @metronomeTitle.
  ///
  /// In zh, this message translates to:
  /// **'节拍器'**
  String get metronomeTitle;

  /// No description provided for @metronomeBpm.
  ///
  /// In zh, this message translates to:
  /// **'BPM'**
  String get metronomeBpm;

  /// No description provided for @metronomeStart.
  ///
  /// In zh, this message translates to:
  /// **'开始'**
  String get metronomeStart;

  /// No description provided for @metronomeStop.
  ///
  /// In zh, this message translates to:
  /// **'停止'**
  String get metronomeStop;

  /// No description provided for @metronomeTimeSignature.
  ///
  /// In zh, this message translates to:
  /// **'拍号'**
  String get metronomeTimeSignature;

  /// No description provided for @metronomeTime44.
  ///
  /// In zh, this message translates to:
  /// **'4/4'**
  String get metronomeTime44;

  /// No description provided for @metronomeTime34.
  ///
  /// In zh, this message translates to:
  /// **'3/4'**
  String get metronomeTime34;

  /// No description provided for @metronomeTime68.
  ///
  /// In zh, this message translates to:
  /// **'6/8'**
  String get metronomeTime68;

  /// No description provided for @metroTimbre.
  ///
  /// In zh, this message translates to:
  /// **'音色'**
  String get metroTimbre;

  /// No description provided for @metroTimbreElectronic.
  ///
  /// In zh, this message translates to:
  /// **'电子音'**
  String get metroTimbreElectronic;

  /// No description provided for @metroTimbreClassic.
  ///
  /// In zh, this message translates to:
  /// **'经典机械'**
  String get metroTimbreClassic;

  /// No description provided for @metroTimbreWood.
  ///
  /// In zh, this message translates to:
  /// **'木质打击'**
  String get metroTimbreWood;

  /// No description provided for @metroTimbreDrum.
  ///
  /// In zh, this message translates to:
  /// **'鼓机风格'**
  String get metroTimbreDrum;

  /// No description provided for @metroPresetTitle.
  ///
  /// In zh, this message translates to:
  /// **'节拍预设'**
  String get metroPresetTitle;

  /// No description provided for @metroCustomTitle.
  ///
  /// In zh, this message translates to:
  /// **'自定义节拍'**
  String get metroCustomTitle;

  /// No description provided for @metroCustomAdd.
  ///
  /// In zh, this message translates to:
  /// **'添加自定义'**
  String get metroCustomAdd;

  /// No description provided for @metroCustomEdit.
  ///
  /// In zh, this message translates to:
  /// **'编辑节拍'**
  String get metroCustomEdit;

  /// No description provided for @metroCustomName.
  ///
  /// In zh, this message translates to:
  /// **'名称'**
  String get metroCustomName;

  /// No description provided for @metroCustomBeats.
  ///
  /// In zh, this message translates to:
  /// **'拍数'**
  String get metroCustomBeats;

  /// No description provided for @metroCustomBeatEdit.
  ///
  /// In zh, this message translates to:
  /// **'点击编辑强弱'**
  String get metroCustomBeatEdit;

  /// No description provided for @metroBeatAccent.
  ///
  /// In zh, this message translates to:
  /// **'强'**
  String get metroBeatAccent;

  /// No description provided for @metroBeatMedium.
  ///
  /// In zh, this message translates to:
  /// **'次强'**
  String get metroBeatMedium;

  /// No description provided for @metroBeatWeak.
  ///
  /// In zh, this message translates to:
  /// **'弱'**
  String get metroBeatWeak;

  /// No description provided for @metroBeatMute.
  ///
  /// In zh, this message translates to:
  /// **'静音'**
  String get metroBeatMute;

  /// No description provided for @metroSave.
  ///
  /// In zh, this message translates to:
  /// **'保存'**
  String get metroSave;

  /// No description provided for @metroDelete.
  ///
  /// In zh, this message translates to:
  /// **'删除'**
  String get metroDelete;

  /// No description provided for @metroTs24.
  ///
  /// In zh, this message translates to:
  /// **'2/4'**
  String get metroTs24;

  /// No description provided for @metroTs34.
  ///
  /// In zh, this message translates to:
  /// **'3/4'**
  String get metroTs34;

  /// No description provided for @metroTs44.
  ///
  /// In zh, this message translates to:
  /// **'4/4'**
  String get metroTs44;

  /// No description provided for @metroTs54.
  ///
  /// In zh, this message translates to:
  /// **'5/4'**
  String get metroTs54;

  /// No description provided for @metroTs68.
  ///
  /// In zh, this message translates to:
  /// **'6/8'**
  String get metroTs68;

  /// No description provided for @metroTs78.
  ///
  /// In zh, this message translates to:
  /// **'7/8'**
  String get metroTs78;

  /// No description provided for @metroTs98.
  ///
  /// In zh, this message translates to:
  /// **'9/8'**
  String get metroTs98;

  /// No description provided for @metroTs128.
  ///
  /// In zh, this message translates to:
  /// **'12/8'**
  String get metroTs128;

  /// No description provided for @metroWaltz.
  ///
  /// In zh, this message translates to:
  /// **'华尔兹'**
  String get metroWaltz;

  /// No description provided for @metroMarch.
  ///
  /// In zh, this message translates to:
  /// **'进行曲'**
  String get metroMarch;

  /// No description provided for @metroSamba.
  ///
  /// In zh, this message translates to:
  /// **'桑巴'**
  String get metroSamba;

  /// No description provided for @metroRumba.
  ///
  /// In zh, this message translates to:
  /// **'伦巴'**
  String get metroRumba;

  /// No description provided for @metroTs24Desc.
  ///
  /// In zh, this message translates to:
  /// **'进行曲风格，律动清晰'**
  String get metroTs24Desc;

  /// No description provided for @metroTs34Desc.
  ///
  /// In zh, this message translates to:
  /// **'华尔兹风格，优雅摇摆'**
  String get metroTs34Desc;

  /// No description provided for @metroTs44Desc.
  ///
  /// In zh, this message translates to:
  /// **'最常见的流行/摇滚节拍'**
  String get metroTs44Desc;

  /// No description provided for @metroTs54Desc.
  ///
  /// In zh, this message translates to:
  /// **'奇数拍，前卫摇滚感'**
  String get metroTs54Desc;

  /// No description provided for @metroTs68Desc.
  ///
  /// In zh, this message translates to:
  /// **'复合拍，浪漫悠扬'**
  String get metroTs68Desc;

  /// No description provided for @metroTs78Desc.
  ///
  /// In zh, this message translates to:
  /// **'不规则奇数拍，紧张推进感'**
  String get metroTs78Desc;

  /// No description provided for @metroTs98Desc.
  ///
  /// In zh, this message translates to:
  /// **'3个三连音组，流动宽广'**
  String get metroTs98Desc;

  /// No description provided for @metroTs128Desc.
  ///
  /// In zh, this message translates to:
  /// **'4个三连音组，布鲁斯慢曲'**
  String get metroTs128Desc;

  /// No description provided for @metroWaltzDesc.
  ///
  /// In zh, this message translates to:
  /// **'维也纳华尔兹，优雅流畅'**
  String get metroWaltzDesc;

  /// No description provided for @metroMarchDesc.
  ///
  /// In zh, this message translates to:
  /// **'军乐进行曲，铿锵有力'**
  String get metroMarchDesc;

  /// No description provided for @metroSambaDesc.
  ///
  /// In zh, this message translates to:
  /// **'欢快热情，弹性切分感'**
  String get metroSambaDesc;

  /// No description provided for @metroRumbaDesc.
  ///
  /// In zh, this message translates to:
  /// **'伦巴舞曲，慢速性感'**
  String get metroRumbaDesc;

  /// No description provided for @themeSettings.
  ///
  /// In zh, this message translates to:
  /// **'主题设置'**
  String get themeSettings;

  /// No description provided for @tunerSettings.
  ///
  /// In zh, this message translates to:
  /// **'调音设置'**
  String get tunerSettings;

  /// No description provided for @languageSettings.
  ///
  /// In zh, this message translates to:
  /// **'语言设置'**
  String get languageSettings;

  /// No description provided for @themeLight.
  ///
  /// In zh, this message translates to:
  /// **'浅色'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In zh, this message translates to:
  /// **'深色'**
  String get themeDark;

  /// No description provided for @themeFreshGreen.
  ///
  /// In zh, this message translates to:
  /// **'清新绿'**
  String get themeFreshGreen;

  /// No description provided for @themeNoblePurple.
  ///
  /// In zh, this message translates to:
  /// **'尊贵紫'**
  String get themeNoblePurple;

  /// No description provided for @themeCandyPink.
  ///
  /// In zh, this message translates to:
  /// **'糖果粉'**
  String get themeCandyPink;

  /// No description provided for @themeCustom.
  ///
  /// In zh, this message translates to:
  /// **'自定义'**
  String get themeCustom;

  /// No description provided for @customThemeTitle.
  ///
  /// In zh, this message translates to:
  /// **'自定义主题'**
  String get customThemeTitle;

  /// No description provided for @customThemePickPrimary.
  ///
  /// In zh, this message translates to:
  /// **'选择主色调'**
  String get customThemePickPrimary;

  /// No description provided for @previewEffect.
  ///
  /// In zh, this message translates to:
  /// **'效果预览'**
  String get previewEffect;

  /// No description provided for @previewBg.
  ///
  /// In zh, this message translates to:
  /// **'背景色'**
  String get previewBg;

  /// No description provided for @previewPrimary.
  ///
  /// In zh, this message translates to:
  /// **'主色调'**
  String get previewPrimary;

  /// No description provided for @previewAccent.
  ///
  /// In zh, this message translates to:
  /// **'强调色'**
  String get previewAccent;

  /// No description provided for @previewText.
  ///
  /// In zh, this message translates to:
  /// **'文字色'**
  String get previewText;

  /// No description provided for @previewGlass.
  ///
  /// In zh, this message translates to:
  /// **'毛玻璃'**
  String get previewGlass;

  /// No description provided for @applyCustomTheme.
  ///
  /// In zh, this message translates to:
  /// **'应用自定义主题'**
  String get applyCustomTheme;

  /// No description provided for @selectA4Freq.
  ///
  /// In zh, this message translates to:
  /// **'选择 A4 频率'**
  String get selectA4Freq;

  /// No description provided for @confirm.
  ///
  /// In zh, this message translates to:
  /// **'确认'**
  String get confirm;

  /// No description provided for @cancel.
  ///
  /// In zh, this message translates to:
  /// **'取消'**
  String get cancel;

  /// No description provided for @historyClearAll.
  ///
  /// In zh, this message translates to:
  /// **'清除全部'**
  String get historyClearAll;

  /// No description provided for @historyClearConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确定要删除所有调音记录吗？'**
  String get historyClearConfirm;
}

class _SDelegate extends LocalizationsDelegate<S> {
  const _SDelegate();

  @override
  Future<S> load(Locale locale) {
    return SynchronousFuture<S>(lookupS(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_SDelegate old) => false;
}

S lookupS(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return SEn();
    case 'zh':
      return SZh();
  }

  throw FlutterError(
    'S.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
