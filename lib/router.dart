import 'package:go_router/go_router.dart';
import 'features/movies/presentation/screens/movie_list_screen.dart';
import 'features/movies/presentation/screens/movie_details_screen.dart';
import 'features/movies/presentation/screens/search_screen.dart';
import 'features/splash/splash_screen.dart';

final GoRouter router = GoRouter(
  initialLocation: '/splash', // ✅ Початковий маршрут - splash
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/',
      builder: (context, state) => const MovieListScreen(),
    ),
    GoRoute(
      path: '/search',
      builder: (context, state) => const SearchScreen(),
    ),
    GoRoute(
      path: '/movie/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return MovieDetailsScreen(movieId: id);
      },
    ),
  ],
);