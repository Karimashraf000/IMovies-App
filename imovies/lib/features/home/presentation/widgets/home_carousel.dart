import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:imovies/core/constants/api_constants.dart';
import 'package:imovies/features/home/data/models/movie_model.dart';

class HomeCarousel extends StatefulWidget {
  final List<MovieModel> trendingMovies;
  const HomeCarousel({super.key, required this.trendingMovies});

  @override
  State<HomeCarousel> createState() => _HomeCarouselState();
}

class _HomeCarouselState extends State<HomeCarousel> {
  int _currentIndex = 0;
  final CarouselSliderController _controller = CarouselSliderController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: MediaQuery.of(context).size.height * 0.02),
        CarouselSlider.builder(
          carouselController: _controller,
          itemCount: widget.trendingMovies.length,
          itemBuilder: (context, index, realIndex) {
            final bool isCenter = index == _currentIndex;

            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              margin: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.width * 0.015,
                vertical: isCenter
                    ? 0
                    : MediaQuery.of(context).size.height * 0.05,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  MediaQuery.of(context).size.width * 0.05,
                ),
                boxShadow: isCenter
                    ? [
                        BoxShadow(
                          color: Colors.black,
                          blurRadius: MediaQuery.of(context).size.width * 0.05,
                          offset: const Offset(0, 10),
                        ),
                      ]
                    : [],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(
                  MediaQuery.of(context).size.width * 0.05,
                ),
                child: ColorFiltered(
                  colorFilter: isCenter
                      ? const ColorFilter.mode(
                          Colors.transparent,
                          BlendMode.multiply,
                        )
                      : ColorFilter.mode(Colors.black38, BlendMode.darken),
                  child: GestureDetector(
                    child: CachedNetworkImage(
                      imageUrl:
                          ApiConstants.imageBaseUrl +
                          widget.trendingMovies[index].posterPath,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                      placeholder: (context, url) => Container(
                        color: Colors.grey[900],
                        child: Center(
                          child: CircularProgressIndicator.adaptive(
                            backgroundColor: Theme.of(context).primaryColor,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Theme.of(context).primaryColorLight,
                            ),
                          ),
                        ),
                      ),
                      errorWidget: (context, url, error) =>
                          const Icon(Icons.error, color: Colors.white),
                    ),
                  ),
                ),
              ),
            );
          },
          options: CarouselOptions(
            height: MediaQuery.of(context).size.height * 0.35,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 4),
            autoPlayAnimationDuration: const Duration(milliseconds: 600),
            autoPlayCurve: Curves.easeInOut,
            enlargeCenterPage: true,
            enlargeFactor: 0.25, // how much bigger the center card is
            viewportFraction: 0.55, // shows parts of side cards
            initialPage: 0,
            onPageChanged: (index, reason) {
              setState(() => _currentIndex = index);
            },
          ),
        ),

        // Dot indicators
        SizedBox(height: MediaQuery.of(context).size.height * 0.035),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ...List.generate(3, (i) {
              final int dotIndex = (_currentIndex - 1 + i);
              final bool isActive = i == 1; // middle is always active
              final bool exists =
                  dotIndex >= 0 && dotIndex < widget.trendingMovies.length;

              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.width * 0.01,
                ),
                width: isActive
                    ? MediaQuery.of(context).size.width * 0.06
                    : MediaQuery.of(context).size.width * 0.02,
                height: MediaQuery.of(context).size.width * 0.02,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    MediaQuery.of(context).size.width * 0.01,
                  ),
                  color: exists
                      ? (isActive
                            ? Theme.of(context).primaryColor
                            : Theme.of(context).primaryColorLight)
                      : Colors.transparent,
                ),
              );
            }),
          ],
        ),
      ],
    );
  }
}
