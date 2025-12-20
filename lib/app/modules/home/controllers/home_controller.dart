import 'package:get/get.dart';
import 'package:myapp/app/data/mock_movies.dart';
import 'package:myapp/app/data/tmdb_service.dart';
import 'package:myapp/services/firebase_service.dart';

class HomeController extends GetxController {
  final searchQuery = ''.obs;

  // TMDB-backed movie lists
  final nowShowing = <Movie>[...mockMovies.where((m) => m.isNowShowing)].obs;
  final comingSoon = <Movie>[...mockMovies.where((m) => !m.isNowShowing)].obs;

  final isLoading = false.obs;
  final error = RxnString();
  final userCity = ''.obs;

  final _tmdbService = const TmdbService();
  final _firebaseService = FirebaseService();

  @override
  void onInit() {
    super.onInit();
    _loadUserCity();
    _loadFromTmdb();
  }

  Future<void> _loadUserCity() async {
    try {
      final city = await _firebaseService.getUserCity();
      if (city != null && city.isNotEmpty) {
        userCity.value = city;
      }
    } catch (e) {
      print('Error loading user city: $e');
    }
  }

  Future<void> _loadFromTmdb() async {
    try {
      isLoading.value = true;
      error.value = null;
      
      print('🎬 Starting TMDB API calls...');
      print('📊 Initial state - Now showing: ${nowShowing.length}, Coming soon: ${comingSoon.length}');

      final now = await _tmdbService.fetchNowPlaying();
      print('✅ Now playing movies loaded: ${now.length}');

      final upcoming = await _tmdbService.fetchUpcoming();
      print('✅ Upcoming movies loaded: ${upcoming.length}');

      // Only update if TMDB returns movies, otherwise keep mock movies
      if (now.isNotEmpty) {
        nowShowing.assignAll(now);
        print('✅ Updated now showing list with ${now.length} movies');
      } else {
        // Ensure mock movies are still there
        if (nowShowing.isEmpty) {
          nowShowing.assignAll(mockMovies.where((m) => m.isNowShowing));
          print('⚠️ TMDB returned empty, restored mock movies for now showing');
        } else {
          print('⚠️ TMDB returned empty, keeping existing ${nowShowing.length} movies');
        }
      }
      
      if (upcoming.isNotEmpty) {
        comingSoon.assignAll(upcoming);
        print('✅ Updated coming soon list with ${upcoming.length} movies');
      } else {
        // Ensure mock movies are still there
        if (comingSoon.isEmpty) {
          comingSoon.assignAll(mockMovies.where((m) => !m.isNowShowing));
          print('⚠️ TMDB returned empty, restored mock movies for coming soon');
        } else {
          print('⚠️ TMDB returned empty, keeping existing ${comingSoon.length} movies');
        }
      }
    } catch (e, stackTrace) {
      print('❌ Error loading TMDB data: $e');
      print('Stack trace: $stackTrace');
      
      // Ensure we always have movies to show
      if (nowShowing.isEmpty) {
        nowShowing.assignAll(mockMovies.where((m) => m.isNowShowing));
        print('🔄 Restored mock movies for now showing after error');
      }
      if (comingSoon.isEmpty) {
        comingSoon.assignAll(mockMovies.where((m) => !m.isNowShowing));
        print('🔄 Restored mock movies for coming soon after error');
      }
      
      // Only show error if we truly have no movies
      if (nowShowing.isEmpty && comingSoon.isEmpty) {
        error.value = e.toString();
      } else {
        error.value = null;
        print('⚠️ TMDB failed but showing ${nowShowing.length + comingSoon.length} mock movies');
      }
    } finally {
      isLoading.value = false;
      print('🏁 Finished loading TMDB data');
      print('📊 Final state - Now showing: ${nowShowing.length} movies');
      print('📊 Final state - Coming soon: ${comingSoon.length} movies');
    }
  }
  
  // Public method to manually refresh
  Future<void> refreshMovies() async {
    await _loadFromTmdb();
  }

  void updateSearch(String value) {
    searchQuery.value = value;
  }

  // Filtered lists based on search query
  List<Movie> get filteredNowShowing {
    if (searchQuery.value.isEmpty) {
      return nowShowing.toList();
    }
    final query = searchQuery.value.toLowerCase();
    return nowShowing.where((movie) {
      return movie.title.toLowerCase().contains(query) ||
          movie.genre.toLowerCase().contains(query);
    }).toList();
  }

  List<Movie> get filteredComingSoon {
    if (searchQuery.value.isEmpty) {
      return comingSoon.toList();
    }
    final query = searchQuery.value.toLowerCase();
    return comingSoon.where((movie) {
      return movie.title.toLowerCase().contains(query) ||
          movie.genre.toLowerCase().contains(query);
    }).toList();
  }
}
