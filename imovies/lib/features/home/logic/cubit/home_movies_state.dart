part of 'home_movies_cubit.dart';

sealed class HomeMoviesState {}

final class HomeMoviesInitial extends HomeMoviesState {}

final class HomeMoviesLoading extends HomeMoviesState {}

final class HomeMoviesLoaded extends HomeMoviesState {
  final List<MovieModel> trendingMovies;
  final List<MovieModel> topRatedMovies;
  final List<MovieModel> upcomingMovies;
  final List<MovieModel> topRatedEgyptian;
  
  HomeMoviesLoaded({
    required this.trendingMovies,
    required this.topRatedMovies,
    required this.upcomingMovies,
    required this.topRatedEgyptian,
  });
}

final class HomeMoviesError extends HomeMoviesState {
  final String message;

  HomeMoviesError({required this.message});
}
