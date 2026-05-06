// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:imovies/core/constants/api_constants.dart';
import 'package:imovies/core/utils/routes.dart';
import 'package:imovies/features/home/data/models/movie_model.dart';

class UpComingMovieCard extends StatelessWidget {
  const UpComingMovieCard({super.key, required this.upcomingMovies});
  final List<MovieModel> upcomingMovies;
  final int index = 0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(
        context,
      ).pushNamed(Routes.details, arguments: upcomingMovies[index]),
      child: Container(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: CachedNetworkImage(
                    imageUrl:
                        ApiConstants.imageBaseUrl +
                        upcomingMovies[index].posterPath,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 6),

            Text(
              upcomingMovies[index].title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 6),
            Text(
              '${upcomingMovies[index].releaseDate.substring(0, 4)} ',
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
