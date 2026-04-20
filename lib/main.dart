import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'l10n/app_localizations.dart';
import 'pages/permission_page.dart';
import 'pages/tuner_page.dart';
import 'pages/settings_page.dart';
import 'pages/history_page.dart';
import 'pages/metronome_page.dart';
import 'pages/onboarding_page.dart';
import 'providers/settings_provider.dart';
import 'theme/app_themes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: HzSeekApp()));
}

class HzSeekApp extends ConsumerWidget {
  const HzSeekApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);

    return MaterialApp(
      title: 'HzSeek',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(settings.themePreset, customPrimary: settings.customPrimaryColor),
      locale: settings.locale,
      supportedLocales: S.supportedLocales,
      localizationsDelegates: S.localizationsDelegates,
      home: const AppShell(),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  bool _hasPermission = false;
  bool _hasSeenOnboarding = false;
  bool _isCheckingOnboarding = true;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _checkOnboarding();
  }

  Future<void> _checkOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    final seen = prefs.getBool('hasSeenOnboarding') ?? false;
    setState(() {
      _hasSeenOnboarding = seen;
      _isCheckingOnboarding = false;
    });
  }

  void _onPermissionGranted() {
    setState(() => _hasPermission = true);
  }

  void _onOnboardingComplete() {
    setState(() => _hasSeenOnboarding = true);
  }

  @override
  Widget build(BuildContext context) {
    if (_isCheckingOnboarding) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (!_hasPermission) {
      return PermissionPage(onPermissionGranted: _onPermissionGranted);
    }

    if (!_hasSeenOnboarding) {
      return OnboardingPage(onComplete: _onOnboardingComplete);
    }

    final s = S.of(context)!;
    final colors = Theme.of(context).extension<CustomColors>();
    final pages = [
      const TunerPage(),
      const MetronomePage(),
      const HistoryPage(),
      const SettingsPage(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: Colors.white.withValues(alpha: 0.15),
              width: 0.5,
            ),
          ),
        ),
        child: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: NavigationBar(
              selectedIndex: _currentIndex,
              onDestinationSelected: (index) {
                setState(() => _currentIndex = index);
              },
              backgroundColor: colors?.glassOverlay ?? Colors.white.withValues(alpha: 0.7),
              indicatorColor: colors?.accentColor.withValues(alpha: 0.2),
              destinations: [
                NavigationDestination(
                  icon: Icon(Icons.music_note_outlined, color: colors?.textSecondary),
                  selectedIcon: Icon(Icons.music_note, color: colors?.accentColor),
                  label: s.navTuner,
                ),
                NavigationDestination(
                  icon: Icon(Icons.timer_outlined, color: colors?.textSecondary),
                  selectedIcon: Icon(Icons.timer, color: colors?.accentColor),
                  label: s.navMetronome,
                ),
                NavigationDestination(
                  icon: Icon(Icons.history_outlined, color: colors?.textSecondary),
                  selectedIcon: Icon(Icons.history, color: colors?.accentColor),
                  label: s.historyTitle,
                ),
                NavigationDestination(
                  icon: Icon(Icons.settings_outlined, color: colors?.textSecondary),
                  selectedIcon: Icon(Icons.settings, color: colors?.accentColor),
                  label: s.navSettings,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
