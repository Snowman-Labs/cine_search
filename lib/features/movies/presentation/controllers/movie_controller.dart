import 'package:flutter/material.dart';
import '../../../../core/domain/entities/movie.dart';
import '../../../../core/domain/usecases/get_top_rated_movies.dart';
import '../../../../core/errors/failures.dart';

class MovieController extends ChangeNotifier {
  final GetTopRatedMovies getTopRatedMovies;

  MovieController({required this.getTopRatedMovies});

  List<Movie> _topRatedMovies = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Movie> get topRatedMovies => _topRatedMovies;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadTopRatedMovies() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await getTopRatedMovies(
      const GetTopRatedMoviesParams(
        page: 1,
        language: 'pt-BR',
        region: 'BR',
      ),
    );

    result.fold(
      (failure) {
        _errorMessage = _mapFailureToMessage(failure);
        _isLoading = false;
        notifyListeners();
      },
      (movies) {
        _topRatedMovies = movies;
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  String _mapFailureToMessage(Failure failure) {
    return switch (failure) {
      ServerFailure() => 'Erro no servidor. Tente novamente mais tarde.',
      NetworkFailure() => 'Erro de conexão. Verifique sua internet.',
      CacheFailure() => 'Erro no cache local.',
      _ => 'Erro inesperado. Tente novamente.',
    };
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
