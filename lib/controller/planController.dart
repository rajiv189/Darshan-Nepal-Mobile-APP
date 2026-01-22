// controllers/plan_controller.dart
// ignore_for_file: file_names

import 'package:darshannepal/consts/consts.dart';
import 'package:get/get.dart';

class PlanController extends GetxController {
  RxString tripTitle = 'My Nepal Trip'.obs;
  RxList<String> selectedPlaces = <String>[].obs;
  Rx<DateTime?> startDate = Rx<DateTime?>(null);
  Rx<DateTime?> endDate = Rx<DateTime?>(null);

  // 7-day itinerary controllers and published texts
  final itineraryControllers = List.generate(7, (_) => TextEditingController());
  var publishedItinerary = List.generate(7, (_) => ''.obs);

  @override
  void onClose() {
    for (var c in itineraryControllers) {
      c.dispose();
    }
    super.onClose();
  }
}
