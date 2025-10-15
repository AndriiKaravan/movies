import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:async';
import '../../data/models/movie_model.dart';
import '../../data/repositories/movie_repository.dart';
import 'movie_provider.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');

class SearchNotifier extends StateNotifier<AsyncValue<List<MovieModel>>> {
  final MovieRepository _repository;
  Timer? _debounceTimer;

  SearchNotifier(this._repository) : super(const AsyncValue.data([]));

  void search(String query) {
    // Скасовуємо попередній таймер
    _debounceTimer?.cancel();

    // Якщо менше 3 символів - очищаємо результати
    if (query.length < 3) {
      state = const AsyncValue.data([]);
      return;
    }

    // Показуємо loading
    state = const AsyncValue.loading();

    // Debounce 500ms
    _debounceTimer = Timer(const Duration(milliseconds: 500), () async {
      try {
        final results = await _repository.searchMovies(query);
        if (mounted) { // Перевіряємо чи notifier ще існує
          state = AsyncValue.data(results);
        }
      } catch (error, stackTrace) {
        if (mounted) {
          state = AsyncValue.error(error, stackTrace);
        }
      }
    });
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }
}

final searchProvider = StateNotifierProvider<SearchNotifier, AsyncValue<List<MovieModel>>>((ref) {
  final repository = ref.watch(movieRepositoryProvider);
  return SearchNotifier(repository);
});