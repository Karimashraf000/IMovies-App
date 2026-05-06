import 'package:bloc/bloc.dart';
import 'package:imovies/features/home/data/models/movie_model.dart';
import 'package:imovies/features/home/data/repositories/home_repository.dart';

part 'home_movies_state.dart';

class HomeMoviesCubit extends Cubit<HomeMoviesState> {
  final HomeRepository homeRepository;

  HomeMoviesCubit(this.homeRepository) : super(HomeMoviesInitial());

  List<MovieModel> trendingMovies = [];
  List<MovieModel> topRatedMovies = [];
  List<MovieModel> upcomingMovies = [];
  List<MovieModel>  topRatedEgyptian = [];

  Future<void> getMovies() async {
    emit(HomeMoviesLoading());

    try {
      // Fetch trending and popular movies concurrently (ai told me this is better than fetching them one after another)
      final results = await Future.wait([
        homeRepository.getTrendingMovies(),
        homeRepository.getTopRatedMovies(),
        homeRepository.getUpcomingMovies(),
        homeRepository. getTopRatedEgyptianMovies()
      ]);
   
      trendingMovies = results[0];
      topRatedMovies = results[1];
      upcomingMovies = results[2];
      topRatedEgyptian = results[3] ;

      emit(
        HomeMoviesLoaded(
          trendingMovies: trendingMovies,
           topRatedMovies: topRatedMovies,
          upcomingMovies: upcomingMovies,
           topRatedEgyptian :  topRatedEgyptian
        ),
      );
    } catch (e) {
      // ignore: avoid_print
      print("Error fetching movies: $e");
      emit(HomeMoviesError(message: e.toString()));
    }
  }
}
