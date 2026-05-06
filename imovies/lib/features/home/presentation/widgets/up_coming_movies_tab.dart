// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:imovies/features/home/data/models/movie_model.dart';
import 'package:imovies/features/home/presentation/widgets/up_coming_movie_card.dart';

class UpComingMoviesTab extends StatelessWidget {
  const UpComingMoviesTab({super.key, required this.upcomingMovies});
  final List<MovieModel> upcomingMovies;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 0.7,
        ),
        itemCount: upcomingMovies.length,
        itemBuilder: (context, index) {
          return UpComingMovieCard(upcomingMovies: [upcomingMovies[index]]);
        },
      ),
    );
  }
}
