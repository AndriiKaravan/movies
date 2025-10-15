import '../../../../core/network/tmdb_api_service.dart';
import '../models/movie_model.dart';
import '../models/movie_details_model.dart';

abstract class MovieRepository {
  Future<List<MovieModel>> getTopRatedMovies({int page = 1});
  Future<MovieDetailsModel> getMovieDetails(int movieId);
  Future<List<MovieModel>> searchMovies(String query, {int page = 1});
}

class MovieRepositoryImpl implements MovieRepository {
  final TmdbApiService _apiService;

  MovieRepositoryImpl(this._apiService);

  @override
  Future<List<MovieModel>> getTopRatedMovies({int page = 1}) =>
      _apiService.getTopRatedMovies(page: page);

  @override
  Future<MovieDetailsModel> getMovieDetails(int movieId) =>
      _apiService.getMovieDetails(movieId);

  @override
  Future<List<MovieModel>> searchMovies(String query, {int page = 1}) =>
      _apiService.searchMovies(query, page: page);
}