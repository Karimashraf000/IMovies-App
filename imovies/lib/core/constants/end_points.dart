class EndPoints {
  static const String trending = "/trending/movie/day";
  static const String popular = "/movie/popular";
  static const String topRated = "/movie/top_rated";
  static const String search = "/search/movie";
  static const String upcomingMovies =
      '/discover/movie?primary_release_date.gte=2026-05-13';
  static const String egyptianMovies =
      "/discover/movie?with_original_language=ar&region=EG&sort_by=popularity.desc";
  static const String egyptianTopRated =
      "/discover/movie?with_original_language=ar&region=EG&sort_by=popularity.desc";
}
