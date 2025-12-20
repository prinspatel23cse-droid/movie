import 'package:get/get.dart';
import 'package:myapp/app/data/mock_movies.dart';

class AllMoviesController extends GetxController {
  final movies = <Movie>[].obs;
  final title = ''.obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Initialize with empty to trigger Obx
    movies.clear();
    title.value = 'Loading...';
  }

  @override
  void onReady() {
    super.onReady();
    // Load movies after controller is fully ready
    _loadMovies();
  }

  void _loadMovies() {
    try {
      final args = Get.arguments ?? {};
      final category = args['category'] as String? ?? 'nowShowing';
      
      print('Loading movies for category: $category');
      print('Arguments: $args');
      
      // Safely extract movies list, handling different types
      List<Movie>? moviesList;
      try {
        final moviesArg = args['movies'];
        print('Movies arg type: ${moviesArg.runtimeType}');
        print('Movies arg value: $moviesArg');
        
        if (moviesArg != null) {
          if (moviesArg is List<Movie>) {
            moviesList = List<Movie>.from(moviesArg);
            print('Extracted ${moviesList.length} movies from List<Movie>');
          } else if (moviesArg is List) {
            // Try to cast if it's a generic list
            try {
              moviesList = moviesArg.cast<Movie>().toList();
              print('Extracted ${moviesList.length} movies from generic List');
            } catch (e) {
              print('Error casting movies list: $e');
              moviesList = null;
            }
          }
        }
      } catch (e) {
        print('Error parsing movies list: $e');
        moviesList = null;
      }
      
      // Determine which movies to show
      List<Movie> moviesToShow;
      
      if (category == 'nowShowing') {
        title.value = 'Now Showing';
        if (moviesList != null && moviesList.isNotEmpty) {
          moviesToShow = moviesList;
          print('Using passed movies list: ${moviesToShow.length} movies');
        } else {
          // Fallback to mock movies
          moviesToShow = mockMovies.where((m) => m.isNowShowing).toList();
          print('Using fallback mock movies: ${moviesToShow.length} movies');
        }
      } else if (category == 'comingSoon') {
        title.value = 'Coming Soon';
        if (moviesList != null && moviesList.isNotEmpty) {
          moviesToShow = moviesList;
          print('Using passed movies list: ${moviesToShow.length} movies');
        } else {
          // Fallback to mock movies
          moviesToShow = mockMovies.where((m) => !m.isNowShowing).toList();
          print('Using fallback mock movies: ${moviesToShow.length} movies');
        }
      } else {
        // Default to now showing if category is unknown
        title.value = 'All Movies';
        moviesToShow = mockMovies.where((m) => m.isNowShowing).toList();
        print('Using default mock movies: ${moviesToShow.length} movies');
      }
      
      // Always assign movies (fallback ensures it's never empty)
      movies.assignAll(moviesToShow);
      
      print('✅ AllMoviesController loaded: category=$category, movies count=${movies.length}');
      if (movies.isNotEmpty) {
        print('Movies: ${movies.map((m) => m.title).join(", ")}');
      } else {
        print('⚠️ WARNING: Movies list is empty after loading!');
      }
    } catch (e, stackTrace) {
      print('❌ Error in _loadMovies: $e');
      print('Stack trace: $stackTrace');
      // Emergency fallback
      title.value = 'All Movies';
      movies.assignAll(mockMovies.where((m) => m.isNowShowing).toList());
    }
  }
}
