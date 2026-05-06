import 'package:imovies/features/search/data/models/search_result_model.dart';
import 'package:imovies/features/search/data/web_services/search_api_service.dart';

class SearchRepository {
  final SearchApiService searchApiService;

  SearchRepository(this.searchApiService);

  Future<List<SearchResultModel>> searchMovies(String query) async {
    final searchResults = await searchApiService.searchMovies(query);
    return searchResults
        .map((movie) => SearchResultModel.fromJson(movie))
        .toList();
  }
}
