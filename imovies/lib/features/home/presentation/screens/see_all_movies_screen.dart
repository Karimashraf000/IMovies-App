import 'package:flutter/material.dart';
import 'package:imovies/features/home/data/models/movie_model.dart';
import 'package:imovies/features/home/presentation/widgets/movies_grid_view.dart';

class SeeAllMoviesScreen extends StatelessWidget {
  const SeeAllMoviesScreen({super.key, required this.movies});

  final List<MovieModel> movies;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "All Movies",
          style: TextStyle(
            color: Theme.of(context).primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        iconTheme: IconThemeData(color: Theme.of(context).primaryColor),
      ),
      body: SingleChildScrollView(
        child: MoviesGridView(
          movies: movies, 
        ),
      ),
    );
  }
}
