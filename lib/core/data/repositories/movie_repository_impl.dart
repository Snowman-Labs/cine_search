import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../domain/entities/movie.dart';
import '../../domain/repositories/movie_repository.dart';
import '../../errors/failures.dart';
import '../datasources/movie_remote_datasource.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieRemoteDataSource remoteDataSource;

  MovieRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Movie>>> getTopRatedMovies({
    int page = 1,
    String language = 'pt-BR',
    String region = 'BR',
  }) async {
    try {
      final movies = await remoteDataSource.getTopRatedMovies(
        page: page,
        language: language,
        region: region,
      );
      return Right(movies);
    } on DioException catch (e) {
      return Left(_handleDioException(e));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Movie>>> getPopularMovies({
    int page = 1,
    String language = 'pt-BR',
    String region = 'BR',
  }) async {
    try {
      final movies = await remoteDataSource.getPopularMovies(
        page: page,
        language: language,
        region: region,
      );
      return Right(movies);
    } on DioException catch (e) {
      return Left(_handleDioException(e));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Movie>>> getNowPlayingMovies({
    int page = 1,
    String language = 'pt-BR',
    String region = 'BR',
  }) async {
    try {
      final movies = await remoteDataSource.getNowPlayingMovies(
        page: page,
        language: language,
        region: region,
      );
      return Right(movies);
    } on DioException catch (e) {
      return Left(_handleDioException(e));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Movie>>> getUpcomingMovies({
    int page = 1,
    String language = 'pt-BR',
    String region = 'BR',
  }) async {
    try {
      final movies = await remoteDataSource.getUpcomingMovies(
        page: page,
        language: language,
        region: region,
      );
      return Right(movies);
    } on DioException catch (e) {
      return Left(_handleDioException(e));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Movie>>> searchMovies({
    required String query,
    int page = 1,
    String language = 'pt-BR',
    String region = 'BR',
  }) async {
    try {
      final movies = await remoteDataSource.searchMovies(
        query: query,
        page: page,
        language: language,
        region: region,
      );
      return Right(movies);
    } on DioException catch (e) {
      return Left(_handleDioException(e));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  Failure _handleDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkFailure('Connection timeout');
      case DioExceptionType.badResponse:
        return ServerFailure('Server error: ${e.response?.statusCode}');
      case DioExceptionType.cancel:
        return const NetworkFailure('Request cancelled');
      case DioExceptionType.connectionError:
        return const NetworkFailure('No internet connection');
      case DioExceptionType.badCertificate:
        return const NetworkFailure('Certificate error');
      case DioExceptionType.unknown:
        return UnknownFailure(e.message ?? 'Unknown error');
    }
  }
}
