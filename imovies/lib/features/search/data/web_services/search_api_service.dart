import 'package:dio/dio.dart';
import 'package:imovies/core/constants/api_constants.dart';
import 'package:imovies/core/constants/end_points.dart';

class SearchApiService {
  late Dio dio;

  SearchApiService() {
    BaseOptions options = BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      queryParameters: {"api_key": ApiConstants.apiKey},
      connectTimeout: Duration(seconds: 30),
      receiveTimeout: Duration(seconds: 30),
    );
    dio = Dio(options);
  }

  Future<List<Map<String, dynamic>>> searchMovies(String query) async {
    try {
      Response response = await dio.get(
        EndPoints.search,
        queryParameters: {
          'query': query,
          
        },
      );
      final List data = response.data["results"];
      return data.cast<Map<String, dynamic>>();
    } catch (e) {
      rethrow;
    }
  }
}
