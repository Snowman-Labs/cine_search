import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import '../../data/datasources/movie_remote_datasource.dart';
import '../../data/repositories/movie_repository_impl.dart';
import '../../domain/repositories/movie_repository.dart';
import '../../domain/usecases/get_top_rated_movies.dart';
import '../http/http_service.dart';

final GetIt sl = GetIt.instance;

Future<void> init() async {
  // External
  sl.registerLazySingleton(() => Dio());

  // Services
  sl.registerLazySingleton<HttpService>(() => HttpServiceImpl(sl()));

  // Data sources
  sl.registerLazySingleton<MovieRemoteDataSource>(
    () => MovieRemoteDataSourceImpl(
      dio: sl(),
      apiKey: const String.fromEnvironment('TMDB_API_KEY', defaultValue: ''),
    ),
  );

  // Repository
  sl.registerLazySingleton<MovieRepository>(
    () => MovieRepositoryImpl(remoteDataSource: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetTopRatedMovies(sl()));
}
