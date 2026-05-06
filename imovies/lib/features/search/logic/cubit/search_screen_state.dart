part of 'search_screen_cubit.dart';

@immutable
sealed class SearchScreenState {}

final class SearchScreenInitial extends SearchScreenState {}

final class SearchScreenLoaded extends SearchScreenState {
  final List<SearchResultModel> searchResults;

  SearchScreenLoaded({required this.searchResults});
}

final class SearchScreenLoading extends SearchScreenState {}

final class SearchScreenError extends SearchScreenState {
  final String message;

  SearchScreenError({required this.message});
}
