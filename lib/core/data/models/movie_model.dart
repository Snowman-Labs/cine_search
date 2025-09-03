import 'dart:convert';
import '../../domain/entities/movie.dart';

class MovieModel extends Movie {
  const MovieModel({
    required super.id,
    required super.title,
    required super.overview,
    super.posterPath,
    super.backdropPath,
    required super.voteAverage,
    required super.voteCount,
    required super.releaseDate,
    required super.genreIds,
    required super.adult,
    required super.originalLanguage,
    required super.originalTitle,
    required super.popularity,
    required super.video,
  });

  factory MovieModel.fromMap(Map<String, dynamic> map) {
    return MovieModel(
      id: map['id'] ?? 0,
      title: map['title'] ?? '',
      overview: map['overview'] ?? '',
      posterPath: map['poster_path'],
      backdropPath: map['backdrop_path'],
      voteAverage: (map['vote_average'] ?? 0.0).toDouble(),
      voteCount: map['vote_count'] ?? 0,
      releaseDate: map['release_date'] ?? '',
      genreIds: List<int>.from(map['genre_ids'] ?? []),
      adult: map['adult'] ?? false,
      originalLanguage: map['original_language'] ?? '',
      originalTitle: map['original_title'] ?? '',
      popularity: (map['popularity'] ?? 0.0).toDouble(),
      video: map['video'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'overview': overview,
      'poster_path': posterPath,
      'backdrop_path': backdropPath,
      'vote_average': voteAverage,
      'vote_count': voteCount,
      'release_date': releaseDate,
      'genre_ids': genreIds,
      'adult': adult,
      'original_language': originalLanguage,
      'original_title': originalTitle,
      'popularity': popularity,
      'video': video,
    };
  }

  factory MovieModel.fromJson(String source) {
    return MovieModel.fromMap(Map<String, dynamic>.from(
      const JsonDecoder().convert(source),
    ));
  }

  String toJson() => const JsonEncoder().convert(toMap());
}
