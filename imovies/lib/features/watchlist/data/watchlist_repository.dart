import 'dart:convert';
import 'package:imovies/features/home/data/models/movie_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WatchlistRepository {
  static const String watchlistKey = 'watchlist_movies';

  // Add movie to watchlist
  Future<void> addToWatchlist(MovieModel movie) async {
    final prefs = await SharedPreferences.getInstance();

    // Get existing watchlist
    List<MovieModel> watchlist = await getWatchlist();

    // Check if movie already exists
    bool alreadyExists = watchlist.any((m) => m.id == movie.id);

    if (!alreadyExists) {
      watchlist.add(movie);

      // Convert to JSON and save
      List<String> jsonList = watchlist
          .map((m) => jsonEncode(m.toJson()))
          .toList();
      await prefs.setStringList(watchlistKey, jsonList);
    }
  }

  // Remove movie from watchlist
  Future<void> removeFromWatchlist(int movieId) async {
    final prefs = await SharedPreferences.getInstance();

    List<MovieModel> watchlist = await getWatchlist();
    watchlist.removeWhere((m) => m.id == movieId);

    // Convert to JSON and save
    List<String> jsonList = watchlist
        .map((m) => jsonEncode(m.toJson()))
        .toList();
    await prefs.setStringList(watchlistKey, jsonList);
  }

  // Get all watchlist movies
  Future<List<MovieModel>> getWatchlist() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> jsonList = prefs.getStringList(watchlistKey) ?? [];

    return jsonList.map((jsonString) {
      Map<String, dynamic> json = jsonDecode(jsonString);
      return MovieModel.fromJson(json);
    }).toList();
  }

  // Check if movie is in watchlist
  Future<bool> isInWatchlist(int movieId) async {
    List<MovieModel> watchlist = await getWatchlist();
    return watchlist.any((m) => m.id == movieId);
  }
}
