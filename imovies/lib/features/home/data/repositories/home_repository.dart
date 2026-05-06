import 'package:imovies/features/home/data/models/movie_model.dart';
import 'package:imovies/features/home/data/web_services/home_api_service.dart';

class HomeRepository {
  HomeApiService homeApiService;

  HomeRepository(this.homeApiService);

  Future<List<MovieModel>> getTrendingMovies() async {
    final trendingMovies = await homeApiService.getTrendingMovies();
    return trendingMovies.map((movie) => MovieModel.fromJson(movie)).toList();
  }

  Future<List<MovieModel>> getTopRatedMovies() async {
    final topRatedMovies = await homeApiService.getTopRatedMovies();
    return topRatedMovies.map((movie) => MovieModel.fromJson(movie)).toList();
  }
  Future<List<MovieModel>> getUpcomingMovies() async {
    final upComingMovies = await homeApiService.getUpcomingMovies();
    return upComingMovies.map((movie) => MovieModel.fromJson(movie)).toList();
  }
   Future<List<MovieModel>>  getTopRatedEgyptianMovies() async {
    final topRatedEgyptianMovies = await homeApiService.getTopRatedEgyptianMovies();
    return topRatedEgyptianMovies.map((movie) => MovieModel.fromJson(movie)).toList();
  }
}
