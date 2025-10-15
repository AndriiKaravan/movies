import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../shared/theme/theme_provider.dart';
import '../providers/search_provider.dart';
import '../widgets/error_widget.dart';
import '../widgets/movie_card.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  Timer? _debounceTimer;

  @override
  void initState() {
    super.initState();
    _focusNode.requestFocus(); // Автофокус на поле пошуку
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    _debounceTimer?.cancel();

    if (query.length < 3) {
      ref.read(searchProvider.notifier).search('');
      return;
    }

    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      ref.read(searchProvider.notifier).search(query);
    });
  }

  @override
  Widget build(BuildContext context) {
    final searchResults = ref.watch(searchProvider);
    final query = _controller.text;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
        leading:
        IconButton(
          icon: SvgPicture.asset('assets/svg/back_icon.svg',
              colorFilter: ColorFilter.mode(
              ref.watch(themeProvider) == AppThemeMode.dark
              ? Colors.white
              : Color(0xFF111111),
            BlendMode.srcIn)),
          onPressed: ()=> context.go('/'),
        ),
      ),
      body: Column(
        children: [
          // Поле пошуку
          Container(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold
              ),
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: Padding(padding: EdgeInsets.all(15), child:
                SvgPicture.asset('assets/svg/search.svg',
                  colorFilter: ColorFilter.mode(
                      ref.watch(themeProvider) == AppThemeMode.dark
                          ? Colors.white
                          : Color(0xFF111111), BlendMode.srcIn),
                )),
                suffixIcon: query.isNotEmpty
                    ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _controller.clear();
                    ref.read(searchProvider.notifier).search('');
                  },
                )
                    : null,
              ),
              onChanged: _onSearchChanged,
              textInputAction: TextInputAction.search,
            ),
          ),

          // Результати
          Expanded(
            child: searchResults.when(
              data: (movies) => Column(
                children: [
                  // Кількість результатів
                  if (movies.isNotEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.only(left: 16),
                      child: Text(
                        'Search results (${movies.length})',
                        style: Theme.of(context).textTheme.titleMedium!.copyWith(
                          fontSize: 18
                        ),
                      ),
                    ),
                  Expanded(
                    child: movies.isEmpty
                        ? _buildEmptyState(query)
                        : GridView.builder(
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
                    ),
                  ),
                ],
              ),
              loading: () => const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 16),
                    Text('Searching movies...'),
                  ],
                ),
              ),
              error: (error, stack) =>
                  CustomErrorWidget(
                    error: 'Search error: $error',
                    onRetry: () => ref.invalidate(searchProvider),
                  ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(String query) {
    return SizedBox();
  }
}