# HzSeek - 吉他调音器

<p align="center">
  <strong>寻频，寻静</strong><br>
  一款高精度、无广告的 Flutter 吉他调音器应用
</p>

---

## 简介

HzSeek 是一款基于 Flutter 开发的跨平台吉他调音器应用，支持 Android 和 iOS。通过手机麦克风实时采集音频，采用 YIN 自相关算法实现高精度音高检测，帮助吉他爱好者随时随地精准调音。

核心目标：**免费、纯净、高精度、功能丰富**。

## 功能特性

### 🎸 核心调音

- **实时音高检测**：基于 YIN 算法，检测精度达 ±1 音分
- **指针式表盘**：直观的圆形表盘显示音分偏差，偏左偏低、偏右偏高
- **频闪模式**：音准时频闪停止，偏离时频闪转动
- **振动反馈**：音高进入准区（±5 音分）时手机振动提示
- **自动弦识别**：智能识别弹奏的弦，自动切换目标音高

### 🎵 调弦模式

- **标准吉他调弦**：E2 A2 D3 G3 B3 E4
- **特殊调弦预设**：Drop D、Open G、DADGAD 等
- **尤克里里支持**：标准 GCEA 调弦
- **自定义调弦**：手动设置每根弦的目标频率，保存为自定义预设
- **参考音播放**：Karplus-Strong 算法合成真实吉他音色参考音

### 🥁 节拍器

- **BPM 调节**：40-220 BPM，支持 Tap Tempo
- **12 种预设节拍**：2/4、3/4、4/4、5/4、6/8、7/8、9/8、12/8、华尔兹、进行曲、桑巴、伦巴
- **自定义节拍**：1-16 拍，每拍可设为强拍/次强拍/弱拍/静音
- **4 种音色**：
  - 电子音：2000Hz/1500Hz/1000Hz 纯正弦波脉冲
  - 经典机械：模拟 Wittner 机械节拍器，干净利落
  - 木质打击：噪声爆发 + 非谐波共鸣，自然木质音感
  - 鼓机风格：Kick/Snare/Hi-hat 合成鼓，808 风格
- **摆锤动画**：实时跟随节拍摆动

### 🎨 主题系统

- **7 套毛玻璃风格主题**：浅色、深色、清新绿、尊贵紫、糖果粉、自定义
- **自定义主题**：HSL 色彩选择器，自由定制主色调
- **BackdropFilter 毛玻璃效果**：全局一致的视觉风格

### 📊 其他功能

- **调音历史记录**：记录每次调音的时间和各弦偏差
- **A4 参考频率调节**：支持 430-450 Hz 范围调节（默认 440Hz）
- **中英文双语**：完整国际化支持
- **首次使用引导**：权限说明和操作教程

## 技术栈

| 类别 | 技术 | 说明 |
|:---|:---|:---|
| 跨平台框架 | Flutter 3.x | 一套代码，iOS/Android 双端部署 |
| 编程语言 | Dart | Flutter 官方语言 |
| 状态管理 | Riverpod v3 | Notifier/NotifierProvider 模式 |
| 音频采集 | record ^6.0.0 | 麦克风 PCM 16-bit 音频流 |
| 音高检测 | YIN 算法 (Dart) | 基于自相关的高精度基频检测 |
| 音频播放 | audioplayers ^6.1.0 | 参考音和节拍器音色播放 |
| 本地存储 | shared_preferences | 用户设置、自定义调弦、主题持久化 |
| 振动反馈 | vibration ^3.1.8 | 跨平台振动 |
| 权限管理 | permission_handler ^12.0.1 | 麦克风权限请求 |
| 国际化 | flutter_localizations + intl | 中英文双语支持 |
| 主题扩展 | ThemeExtension\<CustomColors\> | 毛玻璃风格自定义颜色系统 |

## 快速开始

### 前置要求

- Flutter SDK >= 3.x（推荐最新稳定版）
- Dart SDK >= 3.11.4
- Android Studio / VS Code
- Android SDK（API 26+）
- Xcode 15+（iOS 构建）

### 安装与运行

```bash
# 1. 克隆项目
git clone <repository-url>
cd GuitarTuner/HzSeek

# 2. 安装依赖
flutter pub get

# 3. 生成国际化代码
flutter gen-l10n

# 4. 运行（调试模式）
flutter run

# 5. 构建 Android APK（Release）
flutter build apk --release

# 6. 构建 iOS（需要 macOS + Xcode）
flutter build ios --release
```

### 项目结构

```
lib/
├── l10n/                  # 国际化资源（app_zh.arb, app_en.arb）
├── models/                # 数据模型
│   ├── metronome_preset.dart   # 节拍器预设与自定义模式
│   ├── tuning_preset.dart      # 调弦预设
│   └── tuning_record.dart      # 调音历史记录
├── pages/                 # 页面
│   ├── tuner_page.dart         # 调音器主页面
│   ├── metronome_page.dart     # 节拍器页面
│   ├── settings_page.dart      # 设置页面
│   ├── history_page.dart       # 历史记录页面
│   ├── custom_tuning_page.dart # 自定义调弦页面
│   ├── onboarding_page.dart    # 首次引导页面
│   └── permission_page.dart    # 权限请求页面
├── providers/             # Riverpod 状态管理
│   ├── tuner_provider.dart     # 调音器状态
│   ├── metronome_provider.dart # 节拍器状态
│   ├── settings_provider.dart  # 设置状态
│   ├── history_provider.dart   # 历史记录状态
│   ├── custom_tuning_provider.dart
│   └── audio_processor_provider.dart
├── services/              # 业务服务
│   ├── audio_service.dart           # 音频采集服务
│   ├── pitch_detector.dart          # YIN 音高检测
│   ├── reference_tone_service.dart  # 参考音（Karplus-Strong）
│   ├── metronome_engine.dart        # 节拍引擎
│   └── metronome_audio_manager.dart # 节拍器音色管理
├── theme/                 # 主题
│   └── app_themes.dart         # 毛玻璃主题系统（7 套预设 + 自定义）
├── widgets/               # 通用组件
│   ├── glassmorphic_container.dart # 毛玻璃容器
│   ├── tuner_gauge.dart            # 调音表盘
│   └── strobe_display.dart         # 频闪显示
└── main.dart              # 应用入口
```

## 配置说明

### Android 签名配置

Release 构建需要在 `android/` 目录下创建 `key.properties` 文件：

```properties
storePassword=你的密钥库密码
keyPassword=你的密钥密码
keyAlias=upload
storeFile=/path/to/your/upload-keystore.jks
```

### 应用图标与启动屏

- 图标配置：`pubspec.yaml` 中的 `flutter_launcher_icons` 部分
- 启动屏配置：`pubspec.yaml` 中的 `flutter_native_splash` 部分
- 图标资源路径：`assets/icons/`

### 国际化

- 中文：`lib/l10n/app_zh.arb`
- 英文：`lib/l10n/app_en.arb`
- 生成代码：`flutter gen-l10n`

## 使用说明

### 调音

1. 打开应用，授予麦克风权限
2. 选择调弦模式（标准/特殊调弦/自定义）
3. 弹奏需要调音的弦，观察表盘指针
4. 指针偏左表示音低，偏右表示音高，居中表示准确
5. 音准时表盘变绿并振动提示

<p align="center">
  <img src="document/images/1.jpg" width="30%" alt="调音器主界面">
  <img src="document/images/2.jpg" width="30%" alt="调音中-偏低">
  <img src="document/images/3.jpg" width="30%" alt="调音中-准确">
</p>

### 参考音

- 点击弦按钮自动播放该弦的参考音（真实吉他音色）
- 点击参考音按钮手动播放/停止参考音

<p align="center">
  <img src="document/images/2.jpg" width="30%" alt="参考音播放">
</p>


### 节拍器

1. 切换到节拍器页面
2. 调节 BPM（40-220）
3. 选择音色（电子音/经典机械/木质打击/鼓机风格）
4. 选择预设节拍或创建自定义节拍
5. 点击播放按钮开始

<p align="center">
  <img src="document/images/4.jpg" width="30%" alt="节拍器-自定义节拍">
  <img src="document/images/5.jpg" width="30%" alt="节拍器-音色选择">

</p>

<p align="center">
  <img src="document/images/6.jpg" width="30%" alt="节拍器主界面">
  <img src="document/images/7.jpg" width="30%" alt="节拍器">
  <img src="document/images/8.jpg" width="30%" alt="调音记录">
</p>


### 设置与主题

- 支持多种毛玻璃风格主题切换
- 自定义主色调
- A4 参考频率调节

<p align="center">
  <img src="document/images/9.jpg" width="30%" alt="主题选择页面">
  <img src="document/images/10.jpg" width="30%" alt="主题选择-英文页面">
  <img src="document/images/11.jpg" width="30%" alt="自定义主题">
</p>


## 非功能需求

| 指标 | 目标 |
|:---|:---|
| 音高检测延迟 | ≤ 30ms |
| 频率检测精度 | ±1 音分（安静环境） |
| 最低可检测音高 | E2 (82.41Hz) |
| CPU 占用 | 平均 ≤ 15% |
| 内存占用 | ≤ 80MB |
| Android 兼容 | Android 8.0 (API 26)+ |
| iOS 兼容 | iOS 13+ |

## 贡献指南

欢迎贡献代码！请遵循以下流程：

1. Fork 本仓库
2. 创建功能分支：`git checkout -b feature/your-feature`
3. 提交更改：`git commit -m 'Add some feature'`
4. 推送分支：`git push origin feature/your-feature`
5. 提交 Pull Request

### 代码规范

- 遵循 Dart 官方代码风格
- 运行 `flutter analyze` 确保无警告
- 新功能需添加对应的国际化字符串（中英文）
- 保持与现有代码风格一致

## 许可证

本项目基于 [MIT 许可证](https://opensource.org/licenses/MIT) 开源。

## 致谢 / 相关项目

- [pitch_detector_dart](https://github.com/techpotatoes/pitch_detector_dart) - YIN 算法 Dart 实现参考
- [record](https://pub.dev/packages/record) - Flutter 音频录制插件
- [audioplayers](https://pub.dev/packages/audioplayers) - Flutter 音频播放插件
- [Riverpod](https://riverpod.dev/) - Flutter 状态管理框架
- [freesound.org](https://freesound.org/) - 节拍器参考音色来源（unfa - Metronome pulses）
