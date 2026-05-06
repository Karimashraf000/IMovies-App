import 'package:bloc/bloc.dart';
import 'package:imovies/features/home/data/models/movie_model.dart';
import 'package:imovies/features/watchlist/data/watchlist_repository.dart';

part 'watchlist_state.dart';

class WatchlistCubit extends Cubit<WatchlistState> {
  final WatchlistRepository watchlistRepository;

  WatchlistCubit(this.watchlistRepository) : super(WatchlistInitial());

  // Load all watchlist movies
  Future<void> loadWatchlist() async {
    try {
      emit(WatchlistLoading());

      List<MovieModel> watchlist = await watchlistRepository.getWatchlist();

      if (watchlist.isEmpty) {
        emit(WatchlistEmpty());
      } else {
        emit(WatchlistLoaded(watchlist: watchlist));
      }
    } catch (e) {
      emit(WatchlistError(message: e.toString()));
    }
  }

  // Add movie to watchlist
  Future<void> addToWatchlist(MovieModel movie) async {
    try {
      await watchlistRepository.addToWatchlist(movie);
      emit(MovieAddedToWatchlist(success: true));
      // Reload watchlist after adding
      await loadWatchlist();
    } catch (e) {
      emit(WatchlistError(message: e.toString()));
    }
  }

  // Remove movie from watchlist
  Future<void> removeFromWatchlist(int movieId) async {
    try {
      await watchlistRepository.removeFromWatchlist(movieId);
      emit(MovieRemovedFromWatchlist(success: true));
      // Reload watchlist after removing
      await loadWatchlist();
    } catch (e) {
      emit(WatchlistError(message: e.toString()));
    }
  }

  // Check if movie is in watchlist
  Future<bool> isInWatchlist(int movieId) async {
    return await watchlistRepository.isInWatchlist(movieId);
  }
}
