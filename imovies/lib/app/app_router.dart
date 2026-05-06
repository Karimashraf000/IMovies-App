import 'package:flutter/material.dart';
import 'package:imovies/features/home/data/models/movie_model.dart';
import 'package:imovies/features/home/presentation/screens/movie_details.dart';
import 'package:imovies/features/home/presentation/screens/see_all_movies_screen.dart';
import 'package:imovies/features/search/data/models/search_result_model.dart';
import 'package:imovies/features/search/presentation/screens/search%20_details_screen.dart';
import 'package:imovies/layout/persistent_bottom_navbar.dart';

class AppRouter {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => PersistenBottomNavBar());

      case '/details':
        final movies = settings.arguments as MovieModel;

        return MaterialPageRoute(builder: (_) => MovieDetails(movie: movies));
      case '/SearchresultDetailsPage':
        final movie = settings.arguments as SearchResultModel;
        return MaterialPageRoute(
          builder: (_) => SearchDetailsScreen(movie: movie),
        );
      case '/seeAllTopRated':
        final movies = settings.arguments as List<MovieModel>;

        return MaterialPageRoute(
          builder: (_) => SeeAllMoviesScreen(movies: movies),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(body: Center(child: Text('No Route Found'))),
        );
    }
  }
}
