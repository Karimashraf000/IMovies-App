import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:imovies/core/constants/api_constants.dart';
import 'package:imovies/core/utils/routes.dart';
import 'package:imovies/features/home/data/models/movie_model.dart';
import 'package:imovies/features/watchlist/data/watchlist_repository.dart';
import 'package:imovies/features/watchlist/logic/watchlist_cubit.dart';

class MovieCard extends StatefulWidget {
  const MovieCard({super.key, required this.movie});

  final MovieModel movie;

  @override
  State<MovieCard> createState() => _MovieCardState();
}

class _MovieCardState extends State<MovieCard> {
  bool isInWatchlist = false;

  @override
  void initState() {
    super.initState();
    checkIfInWatchlist();
  }

  Future<void> checkIfInWatchlist() async {
    final isIn = await WatchlistRepository().isInWatchlist(widget.movie.id);
    setState(() {
      isInWatchlist = isIn;
    });
  }

  void toggleWatchlist() {
    if (isInWatchlist) {
      context.read<WatchlistCubit>().removeFromWatchlist(widget.movie.id);
    } else {
      context.read<WatchlistCubit>().addToWatchlist(widget.movie);
    }
    setState(() {
      isInWatchlist = !isInWatchlist;
    });
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.of(
        context,
      ).pushNamed(Routes.details, arguments: widget.movie),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(
            MediaQuery.of(context).size.width * 0.05,
          ),
          color: Theme.of(context).scaffoldBackgroundColor,
        ),
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(
                      MediaQuery.of(context).size.width * 0.02,
                    ),
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(
                            MediaQuery.of(context).size.width * 0.05,
                          ),
                          child: CachedNetworkImage(
                            imageUrl:
                                ApiConstants.imageBaseUrl +
                                widget.movie.posterPath,
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                        Positioned(
                          top: MediaQuery.of(context).size.width * 0.025,
                          right: MediaQuery.of(context).size.width * 0.025,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal:
                                  MediaQuery.of(context).size.width * 0.02,
                              vertical:
                                  MediaQuery.of(context).size.width * 0.01,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black54,
                              borderRadius: BorderRadius.circular(
                                MediaQuery.of(context).size.width * 0.03,
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                  size:
                                      MediaQuery.of(context).size.width * 0.035,
                                ),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.01,
                                ),
                                Text(
                                  widget.movie.rating.toStringAsFixed(1),
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                        0.03,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        // Bookmark button
                        Positioned(
                          top: MediaQuery.of(context).size.width * 0.025,
                          left: MediaQuery.of(context).size.width * 0.025,
                          child: GestureDetector(
                            onTap: toggleWatchlist,
                            child: Container(
                              padding: EdgeInsets.all(
                                MediaQuery.of(context).size.width * 0.015,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black54,
                                borderRadius: BorderRadius.circular(
                                  MediaQuery.of(context).size.width * 0.03,
                                ),
                              ),
                              child: Icon(
                                isInWatchlist
                                    ? Icons.bookmark
                                    : Icons.bookmark_border,
                                color: isInWatchlist
                                    ? Theme.of(context).primaryColor
                                    : Colors.white,
                                size: MediaQuery.of(context).size.width * 0.05,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: MediaQuery.of(context).size.width * 0.015),

                Text(
                  widget.movie.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: MediaQuery.of(context).size.width * 0.035,
                  ),
                ),

                SizedBox(height: MediaQuery.of(context).size.width * 0.015),
                Text(
                  '${widget.movie.releaseDate.substring(0, 4)} ',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: MediaQuery.of(context).size.width * 0.03,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
