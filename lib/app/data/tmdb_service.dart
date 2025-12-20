import 'dart:convert';

import 'package:http/http.dart' as http;

import 'package:myapp/app/data/mock_movies.dart';
import 'package:myapp/app/data/tmdb_config.dart';

/// Service responsible for talking to TMDB API.
class TmdbService {
  const TmdbService();

  Future<List<Movie>> fetchNowPlaying() async {
    final uri = Uri.parse(
      '${TmdbConfig.baseUrl}/movie/now_playing?api_key=${TmdbConfig.apiKey}',
    );

    print('📡 Calling TMDB API: ${uri.toString().replaceAll(TmdbConfig.apiKey, 'API_KEY_HIDDEN')}');
    
    try {
      final response = await http.get(uri).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Request timeout - check your internet connection');
        },
      );
      
      print('📥 Response status: ${response.statusCode}');
      
      if (response.statusCode != 200) {
        print('❌ Error response body: ${response.body}');
        throw Exception('Failed to load now playing movies: ${response.statusCode} - ${response.body}');
      }

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final results = (data['results'] as List<dynamic>? ?? []);
      
      print('📊 Found ${results.length} movies in response');

      return results.map((raw) => _fromTmdb(raw as Map<String, dynamic>, true)).toList();
    } catch (e) {
      print('❌ Exception in fetchNowPlaying: $e');
      rethrow;
    }
  }

  Future<List<Movie>> fetchUpcoming() async {
    final uri = Uri.parse(
      '${TmdbConfig.baseUrl}/movie/upcoming?api_key=${TmdbConfig.apiKey}',
    );

    print('📡 Calling TMDB API: ${uri.toString().replaceAll(TmdbConfig.apiKey, 'API_KEY_HIDDEN')}');
    
    try {
      final response = await http.get(uri).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Request timeout - check your internet connection');
        },
      );
      
      print('📥 Response status: ${response.statusCode}');
      
      if (response.statusCode != 200) {
        print('❌ Error response body: ${response.body}');
        throw Exception('Failed to load upcoming movies: ${response.statusCode} - ${response.body}');
      }

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final results = (data['results'] as List<dynamic>? ?? []);
      
      print('📊 Found ${results.length} movies in response');

      return results.map((raw) => _fromTmdb(raw as Map<String, dynamic>, false)).toList();
    } catch (e) {
      print('❌ Exception in fetchUpcoming: $e');
      rethrow;
    }
  }

  Movie _fromTmdb(Map<String, dynamic> json, bool isNowShowing) {
    final id = (json['id'] ?? '').toString();
    final title = (json['title'] ?? json['name'] ?? 'Untitled').toString();
    final rating = (json['vote_average'] is num)
        ? (json['vote_average'] as num).toDouble()
        : 0.0;
    final posterPath = json['poster_path'] as String?;
    final posterUrl = posterPath != null
        ? '${TmdbConfig.imageBaseUrl}$posterPath'
        : '';

    // TMDB doesn't give us a simple genre string/duration in this call,
    // so we use placeholder values that match your current Movie model.
    return Movie(
      id: id,
      title: title,
      rating: rating,
      posterUrl: posterUrl,
      isNowShowing: isNowShowing,
      genre: 'Movie',
      duration: '2h 00m',
    );
  }
}
