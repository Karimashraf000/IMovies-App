import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:imovies/core/utils/routes.dart';
import 'package:imovies/features/search/logic/cubit/search_screen_cubit.dart';
import 'package:imovies/features/search/presentation/widgets/search_text_field.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Icon(
            Icons.movie_filter_rounded,
            color: Theme.of(context).primaryColor,
            size: 28,
          ),
        ),
        title: Text(
          'IMOVIES',
          style: TextStyle(
            color: Theme.of(context).primaryColor,
            fontWeight: FontWeight.w900,
            fontFamily: 'Oswald',
            fontSize: 22,
            letterSpacing: 2,
          ),
        ),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: Icon(
                  Icons.notifications_outlined,
                  color: Theme.of(context).primaryColorLight,
                  size: 26,
                ),
                onPressed: () {},
              ),
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE9BCB6),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 4),
        ],
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: const SearchTextField(),
          ),
          Divider(height: 1, thickness: 2, color: Colors.white12),
          Expanded(
            child: BlocBuilder<SearchScreenCubit, SearchScreenState>(
              builder: (context, state) {
                if (state is SearchScreenLoading) {
                  return const Center(
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Color(0xFFE9BCB6),
                      ),
                      strokeWidth: 2.5,
                    ),
                  );
                }
                if (state is SearchScreenLoaded) {
                  if (state.searchResults.isEmpty) {
                    return _EmptyResultsPlaceholder();
                  }
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    itemCount: state.searchResults.length,
                    itemBuilder: (context, index) {
                      final movie = state.searchResults[index];
                      return _MovieCard(movie: movie);
                    },
                  );
                }
                if (state is SearchScreenError) {
                  return _ErrorPlaceholder(message: state.message);
                }
                return const _IdlePlaceholder();
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _IdlePlaceholder extends StatelessWidget {
  const _IdlePlaceholder();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.search_rounded,
            size: 64,
            color: Colors.white.withOpacity(0.08),
          ),
          const SizedBox(height: 16),
          Text(
            'Search for movies',
            style: TextStyle(
              color: Colors.white.withOpacity(0.3),
              fontSize: 16,
              letterSpacing: 0.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyResultsPlaceholder extends StatelessWidget {
  const _EmptyResultsPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.movie_filter_outlined,
            size: 64,
            color: Colors.white.withOpacity(0.08),
          ),
          const SizedBox(height: 16),
          Text(
            'No movies found',
            style: TextStyle(
              color: Colors.white.withOpacity(0.4),
              fontSize: 16,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Try a different title or keyword',
            style: TextStyle(
              color: Colors.white.withOpacity(0.2),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorPlaceholder extends StatelessWidget {
  const _ErrorPlaceholder({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline_rounded,
              size: 52,
              color: Color(0xFFE9BCB6),
            ),
            const SizedBox(height: 14),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white54,
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MovieCard extends StatelessWidget {
  const _MovieCard({required this.movie});

  final dynamic movie;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: const Color(0xFF1C1C1E),
        borderRadius: BorderRadius.circular(14),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            Navigator.of(
              context,
            ).pushNamed(Routes.searchresultDetailsPage, arguments: movie);
          },
          splashColor: const Color(0xFFE9BCB6).withOpacity(0.08),
          child: Row(
            children: [
              SizedBox(
                width: 80,
                height: 110,
                child: Image.network(
                  "https://image.tmdb.org/t/p/w200${movie.posterPath}",
                  fit: BoxFit.cover,
                  loadingBuilder: (_, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      color: Colors.white.withOpacity(0.05),
                      child: const Center(
                        child: SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 1.5,
                            valueColor: AlwaysStoppedAnimation(
                              Color(0xFFE9BCB6),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                  errorBuilder: (_, __, ___) => Container(
                    color: Colors.white.withOpacity(0.04),
                    child: const Icon(
                      Icons.broken_image_outlined,
                      color: Colors.white24,
                      size: 28,
                    ),
                  ),
                ),
              ),

              // ── Text info ─────────────────────────────────────────────────
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        movie.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        // -- Two-line cap keeps card heights predictable
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(
                            Icons.calendar_today_outlined,
                            size: 12,
                            color: Color(0xFF8A8A8A),
                            // -- Small icon adds scannability to the date
                          ),
                          const SizedBox(width: 4),
                          Text(
                            movie.releaseDate,
                            style: const TextStyle(
                              color: Color(0xFF8A8A8A),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // -- Chevron nudges the user that the row is tappable
              const Padding(
                padding: EdgeInsets.only(right: 12),
                child: Icon(
                  Icons.chevron_right_rounded,
                  color: Colors.white12,
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
