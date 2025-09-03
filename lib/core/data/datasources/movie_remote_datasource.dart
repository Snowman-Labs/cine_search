import 'package:dio/dio.dart';
import '../models/movie_model.dart';
import '../../../shared/constants/app_constants.dart';

abstract class MovieRemoteDataSource {
  Future<List<MovieModel>> getTopRatedMovies({
    int page = 1,
    String language = 'pt-BR',
    String region = 'BR',
  });

  Future<List<MovieModel>> getPopularMovies({
    int page = 1,
    String language = 'pt-BR',
    String region = 'BR',
  });

  Future<List<MovieModel>> getNowPlayingMovies({
    int page = 1,
    String language = 'pt-BR',
    String region = 'BR',
  });

  Future<List<MovieModel>> getUpcomingMovies({
    int page = 1,
    String language = 'pt-BR',
    String region = 'BR',
  });

  Future<List<MovieModel>> searchMovies({
    required String query,
    int page = 1,
    String language = 'pt-BR',
    String region = 'BR',
  });
}

class MovieRemoteDataSourceImpl implements MovieRemoteDataSource {
  final Dio dio;
  final String apiKey;

  MovieRemoteDataSourceImpl({
    required this.dio,
    required this.apiKey,
  });

  @override
  Future<List<MovieModel>> getTopRatedMovies({
    int page = 1,
    String language = 'pt-BR',
    String region = 'BR',
  }) async {
    final response = await dio.get(
      '${AppConstants.baseUrl}${AppConstants.topRatedMoviesEndpoint}',
      queryParameters: {
        'api_key': apiKey,
        'language': language,
        'page': page,
        'region': region,
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> results = response.data['results'];
      return results.map((movie) => MovieModel.fromMap(movie)).toList();
    } else {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        message: 'Failed to fetch top rated movies',
      );
    }
  }

  @override
  Future<List<MovieModel>> getPopularMovies({
    int page = 1,
    String language = 'pt-BR',
    String region = 'BR',
  }) async {
    final response = await dio.get(
      '${AppConstants.baseUrl}${AppConstants.popularMoviesEndpoint}',
      queryParameters: {
        'api_key': apiKey,
        'language': language,
        'page': page,
        'region': region,
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> results = response.data['results'];
      return results.map((movie) => MovieModel.fromMap(movie)).toList();
    } else {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        message: 'Failed to fetch popular movies',
      );
    }
  }

  @override
  Future<List<MovieModel>> getNowPlayingMovies({
    int page = 1,
    String language = 'pt-BR',
    String region = 'BR',
  }) async {
    final response = await dio.get(
      '${AppConstants.baseUrl}${AppConstants.nowPlayingMoviesEndpoint}',
      queryParameters: {
        'api_key': apiKey,
        'language': language,
        'page': page,
        'region': region,
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> results = response.data['results'];
      return results.map((movie) => MovieModel.fromMap(movie)).toList();
    } else {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        message: 'Failed to fetch now playing movies',
      );
    }
  }

  @override
  Future<List<MovieModel>> getUpcomingMovies({
    int page = 1,
    String language = 'pt-BR',
    String region = 'BR',
  }) async {
    final response = await dio.get(
      '${AppConstants.baseUrl}${AppConstants.upcomingMoviesEndpoint}',
      queryParameters: {
        'api_key': apiKey,
        'language': language,
        'page': page,
        'region': region,
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> results = response.data['results'];
      return results.map((movie) => MovieModel.fromMap(movie)).toList();
    } else {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        message: 'Failed to fetch upcoming movies',
      );
    }
  }

  @override
  Future<List<MovieModel>> searchMovies({
    required String query,
    int page = 1,
    String language = 'pt-BR',
    String region = 'BR',
  }) async {
    final response = await dio.get(
      '${AppConstants.baseUrl}${AppConstants.searchMoviesEndpoint}',
      queryParameters: {
        'api_key': apiKey,
        'query': query,
        'language': language,
        'page': page,
        'region': region,
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> results = response.data['results'];
      return results.map((movie) => MovieModel.fromMap(movie)).toList();
    } else {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        message: 'Failed to search movies',
      );
    }
  }
}
