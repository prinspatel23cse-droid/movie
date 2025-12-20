import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/modules/movie_details/controllers/movie_details_controller.dart';
import 'package:myapp/app/routes/app_routes.dart';
import 'package:myapp/app/utils/navigation_helper.dart';
import 'package:myapp/app/widgets/custom_button.dart';
import 'package:myapp/app/widgets/section_title.dart';

class MovieDetailsView extends GetView<MovieDetailsController> {
  const MovieDetailsView({super.key});

  void _showComingSoonDialog(String movieTitle) {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.grey.shade900,
                Colors.grey.shade800,
              ],
            ),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: Colors.amber.withOpacity(0.3),
              width: 1.5,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.amber.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.calendar_today_rounded,
                  color: Colors.amber,
                  size: 48,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Coming Soon',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.amber,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '$movieTitle is coming soon!\nBookings will be available shortly.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade300,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Get.back();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'OK',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final movie = controller.movie;
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              expandedHeight: 280,
              backgroundColor: Colors.black,
              flexibleSpace: FlexibleSpaceBar(
                background: Hero(
                  tag: movie.id,
                  child: Image.network(
                    movie.posterUrl,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => NavigationHelper.safeBack(),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      movie.title,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _InfoChip(label: movie.genre),
                        const SizedBox(width: 8),
                        _InfoChip(label: movie.duration),
                        const SizedBox(width: 8),
                        Row(
                          children: [
                            const Icon(Icons.star_rounded,
                                color: Colors.amber, size: 20),
                            const SizedBox(width: 4),
                            Text(movie.rating.toStringAsFixed(1)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'In a futuristic city, ${movie.title} follows heroes facing impossible odds. Enjoy immersive visuals and a gripping score in this modern cinema experience.',
                      style: TextStyle(color: Colors.grey.shade300),
                    ),
                    const SizedBox(height: 20),
                    const SectionTitle(title: 'Cast'),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 80,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: controller.cast.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 12),
                        itemBuilder: (_, index) {
                          final actor = controller.cast[index];
                          return Column(
                            children: [
                              CircleAvatar(
                                radius: 24,
                                backgroundImage:
                                    NetworkImage(actor['avatar']!),
                              ),
                              const SizedBox(height: 6),
                              SizedBox(
                                width: 70,
                                child: Text(
                                  actor['name']!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.grey.shade300,
                                    fontSize: 12,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                    const SectionTitle(title: 'Select Date'),
                    const SizedBox(height: 12),
                    Obx(
                      () => Wrap(
                        spacing: 10,
                        children: controller.dates
                            .map(
                              (d) => ChoiceChip(
                                label: Text(d),
                                selected: controller.selectedDate.value == d,
                                onSelected: (_) => controller.selectDate(d),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const SectionTitle(title: 'Select Time'),
                    const SizedBox(height: 12),
                    Obx(
                      () => Wrap(
                        spacing: 10,
                        children: controller.times
                            .map(
                              (t) => ChoiceChip(
                                label: Text(t),
                                selected: controller.selectedTime.value == t,
                                onSelected: (_) => controller.selectTime(t),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                    const SizedBox(height: 24),
                    CustomButton(
                      label: movie.isNowShowing ? 'Book Ticket' : 'Coming Soon',
                      enabled: movie.isNowShowing,
                      onPressed: movie.isNowShowing
                          ? () {
                              Get.toNamed(
                                AppRoutes.seatSelection,
                                arguments: {
                                  'movie': movie,
                                  'date': controller.selectedDate.value,
                                  'time': controller.selectedTime.value,
                                },
                              );
                            }
                          : () {
                              // Show popup for coming soon movies
                              _showComingSoonDialog(movie.title);
                            },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(label),
    );
  }
}

