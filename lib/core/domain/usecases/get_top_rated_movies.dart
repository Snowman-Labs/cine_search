import 'package:dartz/dartz.dart';
import '../entities/movie.dart';
import '../repositories/movie_repository.dart';
import '../../errors/failures.dart';
import 'usecase.dart';

class GetTopRatedMovies implements UseCase<List<Movie>, GetTopRatedMoviesParams> {
  final MovieRepository repository;

  GetTopRatedMovies(this.repository);

  @override
  Future<Either<Failure, List<Movie>>> call(GetTopRatedMoviesParams params) async {
    return await repository.getTopRatedMovies(
      page: params.page,
      language: params.language,
      region: params.region,
    );
  }
}

class GetTopRatedMoviesParams {
  final int page;
  final String language;
  final String region;

  const GetTopRatedMoviesParams({
    this.page = 1,
    this.language = 'pt-BR',
    this.region = 'BR',
  });
}
