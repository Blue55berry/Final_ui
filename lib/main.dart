import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/light_theme.dart';
import 'core/theme/app_theme_provider.dart';
import 'core/theme/app_colors.dart';
import 'screens/app_initializer.dart';
import 'screens/voice/voice_analysis_screen.dart';
import 'screens/verification/message_verification_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Set system UI overlay style for dark mode by default
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: AppColors.darkBackground,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  runApp(
    // Wrap app with theme provider
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const RiskGuardApp(),
    ),
  );
}

class RiskGuardApp extends StatelessWidget {
  const RiskGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    // Update system UI based on theme
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: themeProvider.isDarkMode
            ? Brightness.light
            : Brightness.dark,
        systemNavigationBarColor: themeProvider.isDarkMode
            ? AppColors.darkBackground
            : LightColors.lightBackground,
        systemNavigationBarIconBrightness: themeProvider.isDarkMode
            ? Brightness.light
            : Brightness.dark,
      ),
    );

    return MaterialApp(
      title: 'RiskGuard',
      debugShowCheckedModeBanner: false,
      themeMode: themeProvider.themeMode,
      theme: AppLightTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: const AppInitializer(),
      routes: {
        '/voice': (context) => const VoiceAnalysisScreen(),
        '/verification': (context) => const MessageVerificationScreen(),
      },
    );
  }
}
