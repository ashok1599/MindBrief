import 'package:flutter/material.dart';
import 'package:bitewise/screens/home_screen.dart';
import 'package:bitewise/screens/splash_screen.dart';
import 'package:bitewise/state/learning_state.dart';

void main() {
  runApp(const BiteWiseApp());
}

/// Root widget for the BiteWise micro-learning application.
class BiteWiseApp extends StatefulWidget {
  const BiteWiseApp({
    super.key,
    this.loadNetworkImages = true,
    this.showSplash = true,
  });

  final bool loadNetworkImages;
  final bool showSplash;

  @override
  State<BiteWiseApp> createState() => _BiteWiseAppState();
}

class _BiteWiseAppState extends State<BiteWiseApp> {
  final LearningState _learningState = LearningState();
  late bool _showingSplash = widget.showSplash;

  @override
  void initState() {
    super.initState();
    _learningState.loadPersistedState();
  }

  @override
  void dispose() {
    _learningState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const seedColor = Color(0xFF6366F1);

    ThemeData buildTheme(Brightness brightness) {
      final isDark = brightness == Brightness.dark;
      final scheme = ColorScheme.fromSeed(
        seedColor: seedColor,
        brightness: brightness,
      );
      return ThemeData(
        useMaterial3: true,
        splashFactory: InkRipple.splashFactory,
        colorScheme: scheme,
        scaffoldBackgroundColor: isDark ? const Color(0xFF09090B) : null,
        appBarTheme: AppBarTheme(
          centerTitle: false,
          scrolledUnderElevation: 0,
          backgroundColor: isDark ? const Color(0xFF09090B) : null,
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: isDark ? const Color(0xFF0F0F14) : null,
          indicatorColor: scheme.primaryContainer,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        ),
        cardTheme: CardTheme(
          elevation: 0,
          color: isDark ? const Color(0xFF121218) : null,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(color: scheme.outlineVariant.withOpacity(0.6)),
          ),
        ),
      );
    }

    return MaterialApp(
      title: 'MindBrief',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      home: AnimatedSwitcher(
        duration: const Duration(milliseconds: 350),
        child: _showingSplash
            ? SplashScreen(
                loadNetworkImages: widget.loadNetworkImages,
                onComplete: () {
                  if (mounted) setState(() => _showingSplash = false);
                },
              )
            : HomeScreen(
                state: _learningState,
                loadNetworkImages: widget.loadNetworkImages,
              ),
      ),
    );
  }
}
