// TMDB API configuration.
//
// NOTE: This file contains a raw API key checked into source control.
// In a real production app you should keep this key outside the repo
// (for example using environment variables / build-time config) and
// rotate it if it ever gets leaked.

class TmdbConfig {
  TmdbConfig._();

  /// Your TMDB API key.
  static const String apiKey = '2ffef79f7ae2b9b30d866b7b2b294894';

  /// Base URL for TMDB v3 API.
  static const String baseUrl = 'https://api.themoviedb.org/3';

  /// Base URL for TMDB poster images.
  static const String imageBaseUrl = 'https://image.tmdb.org/t/p/w500';
}
