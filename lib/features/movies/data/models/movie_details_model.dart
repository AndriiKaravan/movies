import 'package:json_annotation/json_annotation.dart';
import '../../../../core/constants/api_constants.dart';
import 'movie_model.dart';

part 'movie_details_model.g.dart';

@JsonSerializable()
class MovieDetailsModel {
  final int id;
  final String title;
  @JsonKey(name: 'overview')
  final String description;
  @JsonKey(name: 'vote_average')
  final double voteAverage;
  @JsonKey(name: 'release_date')
  final String releaseDate;
  @JsonKey(name: 'poster_path')
  final String? posterPath;
  @JsonKey(name: 'backdrop_path')
  final String? backdropPath;

  MovieDetailsModel({
    required this.id,
    required this.title,
    required this.description,
    required this.voteAverage,
    required this.releaseDate,
    this.posterPath,
    this.backdropPath,
  });

  factory MovieDetailsModel.fromJson(Map<String, dynamic> json) => _$MovieDetailsModelFromJson(json);
  Map<String, dynamic> toJson() => _$MovieDetailsModelToJson(this);

  String get posterUrl => '${ApiConstants.imageBaseUrl}/${ApiConstants.posterSize}${posterPath ?? ''}';
  String get backdropUrl => '${ApiConstants.imageBaseUrl}/${ApiConstants.backdropSize}${backdropPath ?? ''}';
}