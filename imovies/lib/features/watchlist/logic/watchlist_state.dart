part of 'watchlist_cubit.dart';

abstract class WatchlistState {}

class WatchlistInitial extends WatchlistState {}

class WatchlistLoading extends WatchlistState {}

class WatchlistLoaded extends WatchlistState {
  final List<MovieModel> watchlist;

  WatchlistLoaded({required this.watchlist});
}

class WatchlistEmpty extends WatchlistState {}

class MovieAddedToWatchlist extends WatchlistState {
  final bool success;

  MovieAddedToWatchlist({required this.success});
}

class MovieRemovedFromWatchlist extends WatchlistState {
  final bool success;

  MovieRemovedFromWatchlist({required this.success});
}

class WatchlistError extends WatchlistState {
  final String message;

  WatchlistError({required this.message});
}
