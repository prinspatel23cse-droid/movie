import 'package:get/get.dart';
import 'package:myapp/app/data/mock_movies.dart';

class MovieDetailsController extends GetxController {
  late final Movie movie;

  final dates = <String>[
    'Today',
    'Tomorrow',
    'Fri, 28',
    'Sat, 29',
  ];
  final times = <String>['12:00', '15:00', '18:30', '21:15'];

  final selectedDate = ''.obs;
  final selectedTime = ''.obs;

  final cast = const [
    {'name': 'Alex Rivera', 'avatar': 'https://i.pravatar.cc/100?img=11'},
    {'name': 'Mia Chen', 'avatar': 'https://i.pravatar.cc/100?img=12'},
    {'name': 'Leo Hart', 'avatar': 'https://i.pravatar.cc/100?img=13'},
    {'name': 'Sara Gomez', 'avatar': 'https://i.pravatar.cc/100?img=14'},
  ];

  @override
  void onInit() {
    super.onInit();
    movie = Get.arguments is Movie ? Get.arguments as Movie : mockMovies.first;
    selectedDate.value = dates.first;
    selectedTime.value = times.first;
  }

  void selectDate(String date) => selectedDate.value = date;

  void selectTime(String time) => selectedTime.value = time;
}

