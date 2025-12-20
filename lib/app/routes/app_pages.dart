import 'package:get/get.dart';
import 'package:myapp/app/bindings/home_binding.dart';
import 'package:myapp/app/bindings/movie_details_binding.dart';
import 'package:myapp/app/bindings/seat_selection_binding.dart';
import 'package:myapp/app/bindings/booking_summary_binding.dart';
import 'package:myapp/app/bindings/payment_binding.dart';
import 'package:myapp/app/bindings/my_bookings_binding.dart';
import 'package:myapp/app/modules/profile/bindings/profile_binding.dart';
import 'package:myapp/app/modules/home/views/home_view.dart';
import 'package:myapp/app/modules/movie_details/views/movie_details_view.dart';
import 'package:myapp/app/modules/seat_selection/views/seat_selection_view.dart';
import 'package:myapp/app/modules/booking_summary/views/booking_summary_view.dart';
import 'package:myapp/app/modules/payment/views/payment_view.dart';
import 'package:myapp/app/modules/my_bookings/views/my_bookings_view.dart';
import 'package:myapp/app/modules/profile/views/profile_view.dart';
import 'package:myapp/app/modules/auth/login/views/login_view.dart';
import 'package:myapp/app/modules/auth/login/bindings/login_binding.dart';
import 'package:myapp/app/modules/auth/register/views/register_view.dart';
import 'package:myapp/app/modules/auth/register/bindings/register_binding.dart';
import 'package:myapp/app/modules/all_movies/views/all_movies_view.dart';
import 'package:myapp/app/modules/all_movies/bindings/all_movies_binding.dart';
import 'package:myapp/app/routes/app_routes.dart';

class AppPages {
  static const initial = AppRoutes.login;

  static final routes = <GetPage>[
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterView(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.movieDetails,
      page: () => const MovieDetailsView(),
      binding: MovieDetailsBinding(),
    ),
    GetPage(
      name: AppRoutes.seatSelection,
      page: () => const SeatSelectionView(),
      binding: SeatSelectionBinding(),
    ),
    GetPage(
      name: AppRoutes.bookingSummary,
      page: () => const BookingSummaryView(),
      binding: BookingSummaryBinding(),
    ),
    GetPage(
      name: AppRoutes.payment,
      page: () => const PaymentView(),
      binding: PaymentBinding(),
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: AppRoutes.myBookings,
      page: () => const MyBookingsView(),
      binding: MyBookingsBinding(),
    ),
    GetPage(
      name: AppRoutes.allMovies,
      page: () => const AllMoviesView(),
      binding: AllMoviesBinding(),
    ),
  ];
}
