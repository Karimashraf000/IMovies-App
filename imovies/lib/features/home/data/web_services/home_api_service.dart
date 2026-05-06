import 'package:dio/dio.dart';
import "package:imovies/core/constants/api_constants.dart";
import 'package:imovies/core/constants/end_points.dart';

class HomeApiService {
  late Dio dio;

  HomeApiService() {
    BaseOptions options = BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      queryParameters: {"api_key": ApiConstants.apiKey},
      connectTimeout: Duration(seconds: 10),
      receiveTimeout: Duration(seconds: 10),
    );
    dio = Dio(options);
  }
  Future<List<Map<String, dynamic>>> getTrendingMovies() async {
    try {
      Response response = await dio.get(EndPoints.trending);

      final List data = response.data["results"];

      return data.cast<Map<String, dynamic>>();
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Map<String, dynamic>>> getTopRatedMovies() async {
    try {
      Response response = await dio.get(EndPoints.topRated);
      final List data = response.data["results"];

      return data.cast<Map<String, dynamic>>();
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Map<String, dynamic>>> getUpcomingMovies() async {
    try {
      Response response = await dio.get(EndPoints.upcomingMovies);
      final List data = response.data["results"];

      return data.cast<Map<String, dynamic>>();
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Map<String, dynamic>>> getTopRatedEgyptianMovies() async {
    try {
      Response response = await dio.get(EndPoints.egyptianTopRated);
      final List data = response.data["results"];

      return data.cast<Map<String, dynamic>>();
    } catch (e) {
      rethrow;
    }
  }
}
