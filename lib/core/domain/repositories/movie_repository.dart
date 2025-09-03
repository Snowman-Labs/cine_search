import 'package:dartz/dartz.dart';
import '../entities/movie.dart';
import '../../errors/failures.dart';

abstract class MovieRepository {
  Future<Either<Failure, List<Movie>>> getTopRatedMovies({
    int page = 1,
    String language = 'pt-BR',
    String region = 'BR',
  });

  Future<Either<Failure, List<Movie>>> getPopularMovies({
    int page = 1,
    String language = 'pt-BR',
    String region = 'BR',
  });

  Future<Either<Failure, List<Movie>>> getNowPlayingMovies({
    int page = 1,
    String language = 'pt-BR',
    String region = 'BR',
  });

  Future<Either<Failure, List<Movie>>> getUpcomingMovies({
    int page = 1,
    String language = 'pt-BR',
    String region = 'BR',
  });

  Future<Either<Failure, List<Movie>>> searchMovies({
    required String query,
    int page = 1,
    String language = 'pt-BR',
    String region = 'BR',
  });
}
