import 'package:dio/dio.dart';
import '../constants/api_constants.dart';
import '../network/dio_client.dart';
import '../../features/movies/data/models/movie_model.dart';
import '../../features/movies/data/models/movie_details_model.dart';

class TmdbApiService {
  final DioClient _dioClient;

  TmdbApiService(this._dioClient);

  Future<List<MovieModel>> getTopRatedMovies({int page = 1}) async {
    try {
      final response = await _dioClient.instance.get(
        '${ApiConstants.topRatedEndpoint}?page=$page',
      );

      final data = response.data['results'] as List;
      return data.map((json) => MovieModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<MovieDetailsModel> getMovieDetails(int movieId) async {
    try {
      final response = await _dioClient.instance.get(
        '${ApiConstants.movieDetailsEndpoint}/$movieId',
      );

      return MovieDetailsModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<MovieModel>> searchMovies(String query, {int page = 1}) async {
    if (query.length < 3) return [];

    try {
      final response = await _dioClient.instance.get(
        '${ApiConstants.searchEndpoint}?query=${Uri.encodeComponent(query)}&page=$page',
      );

      final data = response.data['results'] as List;
      return data.map((json) => MovieModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timeout';
      case DioExceptionType.receiveTimeout:
        return 'Receive timeout';
      case DioExceptionType.badResponse:
        return 'Server error: ${e.response?.statusCode}';
      default:
        return 'Network error occurred';
    }
  }
}