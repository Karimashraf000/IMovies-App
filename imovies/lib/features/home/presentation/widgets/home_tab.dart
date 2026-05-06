// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:imovies/features/home/data/models/movie_model.dart';
import 'package:imovies/features/home/presentation/screens/see_all_movies_screen.dart';
import 'package:imovies/features/home/presentation/widgets/home_carousel.dart';
import 'package:imovies/features/home/presentation/widgets/movie_card.dart';
import 'package:imovies/features/home/presentation/widgets/movies_grid_view.dart';


class HomeTab extends StatelessWidget {
  const HomeTab({
    super.key,
    required this.trendingMovies,
    required this.topRatedMovies,
    required this.topRatedEgyptian,
  });

  final List<MovieModel> trendingMovies;
  final List<MovieModel> topRatedMovies;
  final List<MovieModel> topRatedEgyptian;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HomeCarousel(trendingMovies: trendingMovies),

          SizedBox(height: MediaQuery.of(context).size.height * 0.01),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Top Rated',
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            SeeAllMoviesScreen(movies: topRatedMovies),
                      ),
                    );
                  },
                  child: Text(
                    'See All >',
                    style: TextStyle(
                      color: Theme.of(context).primaryColorLight,
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 10),
          SizedBox(
            height: 250,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: topRatedMovies.take(4).length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: SizedBox(
                    width: 140,
                    child: MovieCard(movie: topRatedMovies[index])
                  ),
                );
              },
            ),
          ),

          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.all(13.0),
            child: Text(
              "Popular In Egypt",
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.white,
              ),
            ),
          ),
         MoviesGridView(movies: topRatedEgyptian),
        ],
      ),
    );
  }
}
