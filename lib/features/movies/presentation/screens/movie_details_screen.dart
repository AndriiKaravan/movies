import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../shared/theme/theme_provider.dart';
import '../../data/models/movie_details_model.dart';
import '../../../../shared/providers/favorites_provider.dart';
import '../providers/movie_provider.dart';
import 'package:intl/intl.dart';

import '../widgets/error_widget.dart';

class MovieDetailsScreen extends ConsumerWidget {
  final int movieId;

  const MovieDetailsScreen({super.key, required this.movieId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final movieDetailsAsync = ref.watch(movieDetailsProvider(movieId));

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: SvgPicture.asset('assets/svg/back_icon.svg',
          colorFilter: ColorFilter.mode(
              ref.watch(themeProvider) == AppThemeMode.dark
                  ? Colors.white
                  : Color(0xFF111111),
          BlendMode.srcIn),
          ),
          onPressed: ()=> context.go('/'),
        ),
        title:
      movieDetailsAsync.when(
        data: (movie) => Text(movie.title),
        loading: () => const Text('Loading...'),
        error: (error, stack) => const Text('Movie Details'),
      ),
      ),
      body: movieDetailsAsync.when(
        data: (movie) => _buildDetailsContent(context, movie, ref),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => CustomErrorWidget(
          error: 'Error: $error',
          onRetry: () => ref.invalidate(movieDetailsProvider(movieId)),
        ),
      ),
    );
  }

  Widget _buildDetailsContent(
    BuildContext context,
    MovieDetailsModel movie,
    WidgetRef ref,
  ) {
    final isFavorite = ref.watch(isFavoriteProvider(movieId));
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Backdrop
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: CachedNetworkImage(
              imageUrl: movie.posterUrl,
              width: MediaQuery.of(context).size.width * 0.7,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Rating: ${movie.voteAverage.toStringAsFixed(0)}',
            style: Theme.of(context).textTheme.titleMedium,
          ),

          const SizedBox(height: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                movie.description.isEmpty
                    ? 'No description available'
                    : movie.description,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 8),
              Text(
                convertDateFormat(movie.releaseDate),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),

          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: Theme.of(context).elevatedButtonTheme.style!.copyWith(
                backgroundColor: MaterialStateProperty.all<Color>(isFavorite ? Colors.transparent : Color(0xFFF2C94C)),
                side: isFavorite ?
                null:
                WidgetStateProperty.all<BorderSide>(BorderSide(
                  width: 0.0,
                  color: Colors.transparent
                )),
              ),
              onPressed: () {
                ref.read(favoritesProvider.notifier).toggleFavorite(movieId);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      ref.read(isFavoriteProvider(movieId))
                          ? 'Added to favorites'
                          : 'Removed from favorites',
                    ),
                  ),
                );
              },
              child: Text(
                isFavorite ? 'Remove from favorites' : 'Add to Favorites',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: isFavorite ? null:Color(0xFF111111),
                  fontSize: 16,
                  fontWeight: FontWeight.w600
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String convertDateFormat(String dateString) {
  final DateTime dateTime = DateTime.parse(dateString);
  final DateFormat formatter = DateFormat('d MMMM yyyy');
  return formatter.format(dateTime);
}
