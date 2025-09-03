class AppConstants {
  // App Information
  static const String appName = 'Cine Search';
  static const String appVersion = '1.0.0';
  
  // API Configuration
  static const String baseUrl = 'https://api.themoviedb.org/3';
  static const String imageBaseUrl = 'https://image.tmdb.org/t/p';
  static const String backdropSize = 'w1280';
  static const String posterSize = 'w500';
  static const String profileSize = 'w185';
  
  // API Endpoints
  static const String popularMoviesEndpoint = '/movie/popular';
  static const String topRatedMoviesEndpoint = '/movie/top_rated';
  static const String nowPlayingMoviesEndpoint = '/movie/now_playing';
  static const String upcomingMoviesEndpoint = '/movie/upcoming';
  static const String searchMoviesEndpoint = '/search/movie';
  static const String movieDetailsEndpoint = '/movie';
  
  // Storage Keys
  static const String favoriteMoviesKey = 'favorite_movies';
  static const String themeKey = 'app_theme';
  static const String languageKey = 'app_language';
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPages = 1000;
  
  // Default Values
  static const String defaultLanguage = 'pt-BR';
  static const String defaultRegion = 'BR';
  
  // Network
  static const int connectionTimeout = 30000;
  static const int receiveTimeout = 30000;
  
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double borderRadius = 12.0;
  static const double smallBorderRadius = 8.0;
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
}
