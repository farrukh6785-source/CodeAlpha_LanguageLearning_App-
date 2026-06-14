import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app_theme.dart';
import 'features/splash/splash_screen.dart';

void main() {
  runApp(
    // Riverpod scope initialized at root layer
    const ProviderScope(
      child: LanguageLearningApp(),
    ),
  );
}

class LanguageLearningApp extends StatelessWidget {
  const LanguageLearningApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Polyglot Core',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark, // Enforce dark theme style layout
      darkTheme: AppTheme.darkTheme,
      home: const SplashScreen(), // 👈 Boots the 4-second splash sequence first
    );
  }
}