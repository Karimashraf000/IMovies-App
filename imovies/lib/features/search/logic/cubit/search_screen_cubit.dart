import 'package:bloc/bloc.dart';
import 'package:imovies/features/search/data/models/search_result_model.dart';
import 'package:imovies/features/search/data/repositories/search_repository.dart';
import 'package:meta/meta.dart';

part 'search_screen_state.dart';

class SearchScreenCubit extends Cubit<SearchScreenState> {
  SearchScreenCubit({required this.searchRepository})
    : super(SearchScreenInitial());
  final SearchRepository searchRepository;

  Future<void> searchMovies(String query) async {
    if (query.trim().isEmpty) {
      emit(SearchScreenInitial());
    }
    emit(SearchScreenLoading());

    try {
      final results = await searchRepository.searchMovies(query);
      emit(SearchScreenLoaded(searchResults: results));
    } catch (e) {
      // print("Error fetching movies: $e");
      emit(SearchScreenError(message: e.toString()));
    }
  }
}
