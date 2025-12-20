import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/modules/all_movies/controllers/all_movies_controller.dart';
import 'package:myapp/app/utils/navigation_helper.dart';
import 'package:myapp/app/widgets/movie_card.dart';

class AllMoviesView extends GetView<AllMoviesController> {
  const AllMoviesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => NavigationHelper.safeBack(),
        ),
        title: Obx(() => Text(controller.title.value)),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF0A0A0F),
              const Color(0xFF1A1A2E),
              const Color(0xFF16213E),
            ],
            stops: const [0.0, 0.5, 1.0],
          ),
        ),
        child: Obx(
          () => controller.movies.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.movie_outlined,
                        size: 64,
                        color: Colors.grey.shade600,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No movies available',
                        style: TextStyle(
                          color: Colors.grey.shade400,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                )
              : LayoutBuilder(
                  builder: (context, constraints) {
                    final screenWidth = constraints.maxWidth;
                    final padding = 16.0;
                    final spacing = 16.0;
                    final crossAxisCount = 2;
                    final availableWidth = screenWidth - (padding * 2) - (spacing * (crossAxisCount - 1));
                    final itemWidth = availableWidth / crossAxisCount;
                    
                    // MovieCard dimensions: 
                    // - Poster: 180px wide x 260px tall
                    // - Text section: ~100-120px wide
                    // - Total: ~280-300px wide x 260px tall
                    // Calculate aspect ratio based on actual card dimensions
                    // Using itemWidth to calculate proper height
                    final cardHeight = 260.0; // Fixed card height based on poster
                    final cardAspectRatio = itemWidth / cardHeight;
                    
                    return GridView.builder(
                      padding: const EdgeInsets.all(16),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        childAspectRatio: cardAspectRatio,
                        crossAxisSpacing: spacing,
                        mainAxisSpacing: spacing,
                      ),
                      itemCount: controller.movies.length,
                      itemBuilder: (context, index) {
                        final movie = controller.movies[index];
                        return FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.topCenter,
                          child: MovieCard(movie: movie),
                        );
                      },
                    );
                  },
                ),
        ),
      ),
    );
  }
}
