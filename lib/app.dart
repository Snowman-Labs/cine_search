import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/presentation/theme/app_theme.dart';
import 'core/services/dependency_injection/injection.dart' as di;
import 'features/movies/presentation/pages/home_page.dart';
import 'features/movies/presentation/controllers/movie_controller.dart';

class CineSearchApp extends StatelessWidget {
  const CineSearchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => MovieController(getTopRatedMovies: di.sl()),
        ),
      ],
      child: MaterialApp(
        title: 'CineSearch',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.dark, // Default to dark theme for cinema aesthetic
        home: const HomePage(),
        routes: {
          '/home': (context) => const HomePage(),
        },
      ),
    );
  }
}
