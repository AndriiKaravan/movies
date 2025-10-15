import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/tmdb_api_service.dart';
import '../../data/models/movie_details_model.dart';
import '../../data/models/movie_model.dart';
import '../../data/repositories/movie_repository.dart';

final movieRepositoryProvider = Provider<MovieRepository>((ref) {
  final dioClient = DioClient();
  final apiService = TmdbApiService(dioClient);
  return MovieRepositoryImpl(apiService);
});

// Top Rated Movies
final topRatedMoviesProvider = FutureProvider<List<MovieModel>>((ref) async {
  final repository = ref.watch(movieRepositoryProvider);
  return repository.getTopRatedMovies();
});

// Movie Details
final movieDetailsProvider = FutureProvider.family<MovieDetailsModel, int>(
      (ref, movieId) async {
    final repository = ref.watch(movieRepositoryProvider);
    return repository.getMovieDetails(movieId);
  },
);