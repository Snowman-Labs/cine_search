import 'package:flutter/material.dart';

import 'core/presentation/theme/app_theme.dart';
import 'features/movies/presentation/pages/home_page.dart';

class CineSearchApp extends StatelessWidget {
  const CineSearchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CineSearch',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark, // Default to dark theme for cinema aesthetic
      home: const HomePage(),
      routes: {
        '/home': (context) => const HomePage(),
      },
    );
  }
}
