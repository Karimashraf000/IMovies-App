import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:imovies/core/constants/api_constants.dart';
import 'package:imovies/features/home/data/models/movie_model.dart';
import 'package:imovies/features/search/data/models/search_result_model.dart';
import 'package:imovies/features/watchlist/data/watchlist_repository.dart';
import 'package:imovies/features/watchlist/logic/watchlist_cubit.dart';

class SearchDetailsScreen extends StatefulWidget {
  const SearchDetailsScreen({super.key, required this.movie});
  final SearchResultModel movie;

  @override
  State<SearchDetailsScreen> createState() => _MovieDetailsState();
}

class _MovieDetailsState extends State<SearchDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _HeroSection(movie: widget.movie),
                _Overview(movie: widget.movie),
                SizedBox(height: MediaQuery.of(context).size.height * 0.02),
              ],
            ),
          ),
          _TopBar(movie: widget.movie),
        ],
      ),
    );
  }
}

// top bar on the photo (back ,share)

class _TopBar extends StatefulWidget {
  final SearchResultModel? movie;
  const _TopBar({this.movie});

  @override
  State<_TopBar> createState() => _TopBarState();
}

class _TopBarState extends State<_TopBar> {
  bool isInWatchlist = false;

  @override
  void initState() {
    super.initState();
    if (widget.movie != null) {
      checkIfInWatchlist();
    }
  }

  Future<void> checkIfInWatchlist() async {
    final isIn = await WatchlistRepository().isInWatchlist(widget.movie!.id);
    setState(() {
      isInWatchlist = isIn;
    });
  }

  void toggleWatchlist() {
    if (widget.movie == null) return;

    // Convert SearchResultModel to MovieModel
    final movieModel = MovieModel(
      id: widget.movie!.id,
      title: widget.movie!.title,
      posterPath: widget.movie!.posterPath,
      backdropPath: widget.movie!.backdropPath,
      rating: widget.movie!.rating,
      overview: widget.movie!.overview,
      releaseDate: widget.movie!.releaseDate,
      genreIds: widget.movie!.genreIds,
    );

    if (isInWatchlist) {
      context.read<WatchlistCubit>().removeFromWatchlist(widget.movie!.id);
    } else {
      context.read<WatchlistCubit>().addToWatchlist(movieModel);
    }
    setState(() {
      isInWatchlist = !isInWatchlist;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _CircleBtn(
              icon: Icons.arrow_back_ios_new_rounded,
              onTap: () => Navigator.pop(context),
            ),
            Row(
              children: [
                _CircleBtn(
                  icon: isInWatchlist ? Icons.bookmark : Icons.bookmark_border,
                  onTap: toggleWatchlist,
                  color: isInWatchlist
                      ? Theme.of(context).primaryColor
                      : Colors.white,
                ),
                SizedBox(width: 8),
                _CircleBtn(icon: Icons.ios_share_rounded, onTap: () {}),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CircleBtn extends StatelessWidget {
  const _CircleBtn({
    required this.icon,
    required this.onTap,
    this.color = Colors.white,
  });
  final IconData icon;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: MediaQuery.of(context).size.width * 0.095,
        height: MediaQuery.of(context).size.width * 0.095,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.black45,
          border: Border.all(color: Colors.white12),
        ),
        child: Icon(
          icon,
          color: color,
          size: MediaQuery.of(context).size.width * 0.045,
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({required this.movie});
  final SearchResultModel movie;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.47,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  MediaQuery.of(context).size.width * 0.075,
                ),
              ),
              child: CachedNetworkImage(
                imageUrl: ApiConstants.imageBaseUrl + movie.posterPath,
                fit: BoxFit.cover,
              ),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.black, Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
            ),
            Positioned(
              bottom: MediaQuery.of(context).size.width * 0.05,
              left: MediaQuery.of(context).size.width * 0.04,
              right: MediaQuery.of(context).size.width * 0.04,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: MediaQuery.of(context).size.width * 0.08,
                      fontWeight: FontWeight.w900,
                      height: 1.1,
                      letterSpacing: -0.6,
                      shadows: [
                        Shadow(
                          blurRadius: MediaQuery.of(context).size.width * 0.03,
                          color: Colors.black,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                  _MovieMeta(movie: movie),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MovieMeta extends StatelessWidget {
  const _MovieMeta({required this.movie});
  final SearchResultModel movie;

  @override
  Widget build(BuildContext context) {
    final year = movie.releaseDate.isNotEmpty
        ? movie.releaseDate.substring(0, 4)
        : '—';
    return Padding(
      padding: EdgeInsets.all(MediaQuery.of(context).size.width * 0.01),
      child: Row(
        children: [
          _MetaLabel(year),
          Container(
            height: MediaQuery.of(context).size.height * 0.006,
            width: MediaQuery.of(context).size.height * 0.006,
            margin: EdgeInsets.fromLTRB(
              MediaQuery.of(context).size.width * 0.025,
              0,
              MediaQuery.of(context).size.width * 0.025,
              0,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                MediaQuery.of(context).size.width * 0.06,
              ),
              color: Colors.grey,
            ),
          ),
          _RatingBadge(rating: movie.rating),
        ],
      ),
    );
  }
}

class _RatingBadge extends StatelessWidget {
  const _RatingBadge({required this.rating});
  final double rating;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width * 0.02,
        vertical: MediaQuery.of(context).size.width * 0.0075,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1A0A),
        borderRadius: BorderRadius.circular(
          MediaQuery.of(context).size.width * 0.015,
        ),
        border: Border.all(color: const Color(0xFF3D3010)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star_rounded, color: Color(0xFFFFCC00), size: 13),
          const SizedBox(width: 4),
          Text(
            rating.toStringAsFixed(1),
            style: const TextStyle(
              color: Color(0xFFFFCC00),
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _Overview extends StatelessWidget {
  const _Overview({required this.movie});
  final SearchResultModel movie;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.6,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(45),
          topRight: Radius.circular(45),
        ),
        color: Theme.of(context).scaffoldBackgroundColor,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Overview',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
                fontFamily: 'Oswald',
              ),
            ),
            const SizedBox(height: 10),
            Text(
              movie.overview,
              style: TextStyle(
                color: Colors.white.withOpacity(0.65),
                fontSize: 14.5,
                height: 1.65,
                letterSpacing: 0.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetaLabel extends StatelessWidget {
  const _MetaLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: Colors.white.withOpacity(0.55),
        fontSize: 13,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
      ),
    );
  }
}
