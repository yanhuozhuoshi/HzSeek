// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class SZh extends S {
  SZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'HzSeek';

  @override
  String get appSlogan => '寻频，寻静';

  @override
  String get appDescription => '寻找那个精确的赫兹数值';

  @override
  String get permissionTitle => '需要麦克风权限';

  @override
  String get permissionDesc => 'HzSeek 需要访问您的麦克风来检测吉他弦的音高。没有麦克风权限，调音器无法工作。';

  @override
  String get permissionDenied => '麦克风权限已被永久拒绝，请在应用设置中手动开启。';

  @override
  String get permissionGrant => '授权麦克风';

  @override
  String get permissionRequesting => '请求中…';

  @override
  String get permissionNoAccess => '无权限则无法调音——麦克风是必需的。';

  @override
  String get openSettings => '打开设置';

  @override
  String get onboardingMicTitle => '麦克风权限';

  @override
  String get onboardingMicDesc => 'HzSeek 使用麦克风来聆听您的吉他并检测音高。请在弹窗中授权麦克风权限。';

  @override
  String get onboardingPlayTitle => '弹奏单音';

  @override
  String get onboardingPlayDesc => '每次只拨动一根弦。为获得最佳效果，请用手指或拨片弹奏干净的单音，避免其他弦同时发声。';

  @override
  String get onboardingGaugeTitle => '读取表盘';

  @override
  String get onboardingGaugeDesc =>
      '指针显示您的偏差。当指针居中在绿色区域（±5音分）时，表示弦已调准。您还会感受到短促的振动。';

  @override
  String get onboardingStartTitle => '准备调音！';

  @override
  String get onboardingStartDesc => '在底部选择一根弦，或在设置中启用自动检测。让我们找到完美的音准！';

  @override
  String get skip => '跳过';

  @override
  String get next => '下一步';

  @override
  String get startTuning => '开始调音';

  @override
  String get navTuner => '调音';

  @override
  String get navSettings => '设置';

  @override
  String get navMetronome => '节拍器';

  @override
  String stringLabel(String name) {
    return '$name';
  }

  @override
  String centsDisplay(String cents) {
    return '$cents 音分';
  }

  @override
  String hzDisplay(String freq) {
    return '$freq Hz';
  }

  @override
  String get noSignal => '-- Hz';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsTheme => '主题';

  @override
  String get settingsThemeMode => '主题模式';

  @override
  String get settingsThemeSystem => '跟随系统';

  @override
  String get settingsThemeLight => '浅色';

  @override
  String get settingsThemeDark => '深色';

  @override
  String get settingsTuning => '调音';

  @override
  String get settingsReferenceA4 => '参考音 A4';

  @override
  String get settingsVibration => '振动反馈';

  @override
  String get settingsVibrationDesc => '调准时振动（±5音分）';

  @override
  String get settingsAutoDetect => '自动弦识别';

  @override
  String get settingsAutoDetectDesc => '自动检测弹奏的是哪根弦';

  @override
  String get settingsAbout => '关于';

  @override
  String get settingsAboutVersion => 'v1.0.0\n寻频，寻静。';

  @override
  String get settingsLanguage => '语言';

  @override
  String get instrumentGuitar => '吉他';

  @override
  String get instrumentUkulele => '尤克里里';

  @override
  String get instrumentSelect => '选择乐器';

  @override
  String get presetStandard => '标准 EADGBE';

  @override
  String get presetDropD => 'Drop D';

  @override
  String get presetOpenG => 'Open G';

  @override
  String get presetDadgad => 'DADGAD';

  @override
  String get presetUkuleleStandard => '标准 GCEA';

  @override
  String get presetCustom => '自定义';

  @override
  String get themeModeDialogTitle => '主题模式';

  @override
  String get referenceDialogTitle => '参考音 A4 频率';

  @override
  String get languageDialogTitle => '选择语言';

  @override
  String get languageZh => '简体中文';

  @override
  String get languageEn => 'English';

  @override
  String get strobeMode => '频闪模式';

  @override
  String get gaugeMode => '指针模式';

  @override
  String get modeSwitch => '切换模式';

  @override
  String get historyTitle => '调音记录';

  @override
  String get historyEmpty => '暂无调音记录';

  @override
  String historyPreset(String name) {
    return '预设：$name';
  }

  @override
  String historyAvgDeviation(String deviation) {
    return '平均偏差：$deviation 音分';
  }

  @override
  String get referenceTone => '参考音';

  @override
  String get referenceToneStop => '停止';

  @override
  String referenceTonePlaying(int freq) {
    return '正在播放 ${freq}Hz';
  }

  @override
  String get customTuningTitle => '自定义调弦';

  @override
  String get customTuningSave => '保存预设';

  @override
  String get customTuningName => '预设名称';

  @override
  String customTuningStringFreq(int index) {
    return '$index弦频率 (Hz)';
  }

  @override
  String get customTuningDelete => '删除';

  @override
  String get customTuningAdd => '添加自定义调弦';

  @override
  String get volumeTooLow => '请增大弹奏音量';

  @override
  String get volumeLabel => '音量';

  @override
  String get metronomeTitle => '节拍器';

  @override
  String get metronomeBpm => 'BPM';

  @override
  String get metronomeStart => '开始';

  @override
  String get metronomeStop => '停止';

  @override
  String get metronomeTimeSignature => '拍号';

  @override
  String get metronomeTime44 => '4/4';

  @override
  String get metronomeTime34 => '3/4';

  @override
  String get metronomeTime68 => '6/8';

  @override
  String get metroTimbre => '音色';

  @override
  String get metroTimbreElectronic => '电子音';

  @override
  String get metroTimbreClassic => '经典机械';

  @override
  String get metroTimbreWood => '木质打击';

  @override
  String get metroTimbreDrum => '鼓机风格';

  @override
  String get metroPresetTitle => '节拍预设';

  @override
  String get metroCustomTitle => '自定义节拍';

  @override
  String get metroCustomAdd => '添加自定义';

  @override
  String get metroCustomEdit => '编辑节拍';

  @override
  String get metroCustomName => '名称';

  @override
  String get metroCustomBeats => '拍数';

  @override
  String get metroCustomBeatEdit => '点击编辑强弱';

  @override
  String get metroBeatAccent => '强';

  @override
  String get metroBeatMedium => '次强';

  @override
  String get metroBeatWeak => '弱';

  @override
  String get metroBeatMute => '静音';

  @override
  String get metroSave => '保存';

  @override
  String get metroDelete => '删除';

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
  String get metroWaltz => '华尔兹';

  @override
  String get metroMarch => '进行曲';

  @override
  String get metroSamba => '桑巴';

  @override
  String get metroRumba => '伦巴';

  @override
  String get metroTs24Desc => '进行曲风格，律动清晰';

  @override
  String get metroTs34Desc => '华尔兹风格，优雅摇摆';

  @override
  String get metroTs44Desc => '最常见的流行/摇滚节拍';

  @override
  String get metroTs54Desc => '奇数拍，前卫摇滚感';

  @override
  String get metroTs68Desc => '复合拍，浪漫悠扬';

  @override
  String get metroTs78Desc => '不规则奇数拍，紧张推进感';

  @override
  String get metroTs98Desc => '3个三连音组，流动宽广';

  @override
  String get metroTs128Desc => '4个三连音组，布鲁斯慢曲';

  @override
  String get metroWaltzDesc => '维也纳华尔兹，优雅流畅';

  @override
  String get metroMarchDesc => '军乐进行曲，铿锵有力';

  @override
  String get metroSambaDesc => '欢快热情，弹性切分感';

  @override
  String get metroRumbaDesc => '伦巴舞曲，慢速性感';

  @override
  String get themeSettings => '主题设置';

  @override
  String get tunerSettings => '调音设置';

  @override
  String get languageSettings => '语言设置';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get themeFreshGreen => '清新绿';

  @override
  String get themeNoblePurple => '尊贵紫';

  @override
  String get themeCandyPink => '糖果粉';

  @override
  String get themeCustom => '自定义';

  @override
  String get customThemeTitle => '自定义主题';

  @override
  String get customThemePickPrimary => '选择主色调';

  @override
  String get previewEffect => '效果预览';

  @override
  String get previewBg => '背景色';

  @override
  String get previewPrimary => '主色调';

  @override
  String get previewAccent => '强调色';

  @override
  String get previewText => '文字色';

  @override
  String get previewGlass => '毛玻璃';

  @override
  String get applyCustomTheme => '应用自定义主题';

  @override
  String get selectA4Freq => '选择 A4 频率';

  @override
  String get confirm => '确认';

  @override
  String get cancel => '取消';

  @override
  String get historyClearAll => '清除全部';

  @override
  String get historyClearConfirm => '确定要删除所有调音记录吗？';
}
