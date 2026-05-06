// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:imovies/features/home/data/models/movie_model.dart';
import 'package:imovies/features/home/presentation/widgets/Egyptian_movies_card.dart';


class MoviesGridView extends StatefulWidget {
  const MoviesGridView({super.key, required this.movies});
  final List<MovieModel> movies;

  @override
  State<MoviesGridView> createState() => _MoviesGridViewState();
}

class _MoviesGridViewState extends State<MoviesGridView> {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 0.7,
      ),
      itemCount: widget.movies.length,
      itemBuilder: (context, index) {
        return EgyptianMoviesCard(
    
          topRatedEgyptian: [widget.movies[index]],
        );
      },
    );
  }
}
