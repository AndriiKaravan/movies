class ApiConstants {
  static const String baseUrl = 'https://api.themoviedb.org/3';
  static const String imageBaseUrl = 'https://image.tmdb.org/t/p';
  static const String readAccessToken =
      'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI0MGZhMjRjYjJiOTY4NjU4NjZhYjQwOTI0MGNlZGIzNiIsIm5iZiI6MTc2MDM2MTY2OS43MzEsInN1YiI6IjY4ZWNmY2M1NTExN2I5NTE3MDVlZTc5MiIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.9IKVvbrvxDshmS1xe7wJfZuzLqE7PSaz9MVc89DlSx8';

  static const String topRatedEndpoint = '/movie/top_rated';
  static const String movieDetailsEndpoint = '/movie';
  static const String searchEndpoint = '/search/movie';

  static const String posterSize = 'w500';
  static const String backdropSize = 'w780';
}