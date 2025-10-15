import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../shared/theme/theme_provider.dart';
import '../../../../shared/widgets/loading_shimmer.dart';
import '../../data/models/movie_model.dart';
import '../providers/movie_provider.dart';
import '../widgets/error_widget.dart';
import '../widgets/movie_card.dart';

class MovieListScreen extends ConsumerStatefulWidget {
  const MovieListScreen({super.key});

  @override
  ConsumerState<MovieListScreen> createState() => _MovieListScreenState();
}

class _MovieListScreenState extends ConsumerState<MovieListScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final topRatedMoviesAsync = ref.watch(topRatedMoviesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Top Rated Movies'),
        actions: [
          IconButton(
            icon: SvgPicture.asset('assets/svg/search.svg',
              colorFilter: ColorFilter.mode(
                  ref.watch(themeProvider) == AppThemeMode.dark
                  ? Colors.white
                  : Color(0xFF111111), BlendMode.srcIn),
            ),
            onPressed: () => context.go('/search'),
          ),
          Consumer(
            builder: (context, ref, child) {
              return IconButton(
                icon: ref.watch(themeProvider) == AppThemeMode.dark
                      ? SvgPicture.asset('assets/svg/night.svg',)
                      : SvgPicture.asset('assets/svg/day.svg',),
                onPressed: () => _toggleTheme(),
              );
            },
          ),
        ],
      ),
      body: topRatedMoviesAsync.when(
        data: (movies) => _buildMoviesGrid(movies),
        loading: () => const ShimmerLoading(),
        error: (error, stack) =>
            CustomErrorWidget(
              error: 'Error: $error',
              onRetry: () => ref.invalidate(topRatedMoviesProvider),
            ),
      ),
    );
  }

  Widget _buildMoviesGrid(List<MovieModel> movies) {
    if (movies.isEmpty) {
      return const Center(child: Text('No movies found'));
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.59,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: movies.length,
      itemBuilder: (context, index) {
        final movie = movies[index];
        return MovieCard(
          movie: movie,
        );
      },
    );
  }

  void _toggleTheme() {
    ref.read(themeProvider.notifier).toggleTheme();
  }
}