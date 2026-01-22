// screens/plan_screen.dart
// ignore_for_file: use_key_in_widget_constructors, prefer_const_constructors, unnecessary_import, duplicate_import, depend_on_referenced_packages, unused_import

import 'package:darshannepal/consts/colors.dart';
import 'package:darshannepal/consts/consts.dart';
import 'package:darshannepal/controller/planController.dart';
import 'package:darshannepal/screens/Plan%20screen/weather_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/////////////////////////////////////////////////////////////////////////////////////////

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// class PlanScreen extends StatelessWidget {
//   final PlanController controller = Get.put(PlanController());

//   final List<String> availablePlaces = [
//     'Pashupatinath Temple',
//     'Swayambhunath',
//     'Pokhara Lakeside',
//     'Lumbini Garden',
//     'Mount Everest Viewpoint',
//     'Gadhi mai',
//     'Janakpur'
//   ];

//   @override
//   Widget build(BuildContext context) {
//     final screenHeight = MediaQuery.of(context).size.height;
//     final screenWidth = MediaQuery.of(context).size.width;

//     return Scaffold(
//       extendBodyBehindAppBar: false,
//       backgroundColor: Colors.blue.withOpacity(0.8),
//       appBar: AppBar(
//         automaticallyImplyLeading: false,
//         backgroundColor: Colors.blue.withOpacity(0.8),
//         elevation: 0,
//         title: const Text(
//           'Plan Your Trip',
//           style: TextStyle(fontFamily: 'bold'),
//         ),
//         centerTitle: true,
//       ),
//       body: Stack(
//         children: [
//           // Blur glass effect
//           Container(
//             height: screenHeight,
//             width: screenWidth,
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   Colors.yellow.shade200.withOpacity(0.3),
//                   Colors.white.withOpacity(0.2),
//                 ],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//             ),
//           ),
//           BackdropFilter(
//             filter: ImageFilter.blur(sigmaX: 15.0, sigmaY: 15.0),
//             child: Container(
//               color: Colors.transparent,
//             ),
//           ),

//           // Main content
//           SafeArea(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   /// Trip Title
//                   Obx(() => TextField(
//                         style: const TextStyle(color: Colors.black),
//                         decoration: InputDecoration(
//                           filled: true,
//                           fillColor: Colors.white.withOpacity(0.8),
//                           labelText: 'Trip Title',
//                           labelStyle: const TextStyle(color: Colors.black),
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                         ),
//                         controller: TextEditingController(
//                             text: controller.tripTitle.value),
//                         onChanged: (val) => controller.tripTitle.value = val,
//                       )),
//                   const SizedBox(height: 16),

//                   /// Select Places
//                   const Text(
//                     "Select Places to Visit",
//                     style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                         color: Colors.black),
//                   ),
//                   const SizedBox(height: 8),
//                   Wrap(
//                     spacing: 8,
//                     children: availablePlaces.map((place) {
//                       return Obx(() {
//                         final isSelected =
//                             controller.selectedPlaces.contains(place);
//                         return FilterChip(
//                           backgroundColor: Colors.white.withOpacity(0.8),
//                           selectedColor: Colors.blueAccent,
//                           label: Text(place),
//                           selected: isSelected,
//                           onSelected: (_) {
//                             if (isSelected) {
//                               controller.selectedPlaces.remove(place);
//                             } else {
//                               controller.selectedPlaces.add(place);
//                             }
//                           },
//                         );
//                       });
//                     }).toList(),
//                   ),
//                   const SizedBox(height: 16),

//                   /// Select Dates
//                   const Text(
//                     "Select Travel Dates",
//                     style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                         color: Colors.black),
//                   ),
//                   const SizedBox(height: 8),
//                   Row(
//                     children: [
//                       Expanded(
//                         child: Obx(() => ElevatedButton(
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: Colors.blue[400],
//                               ),
//                               onPressed: () => _pickDate(context, true),
//                               child: Text(controller.startDate.value == null
//                                   ? 'Start Date'
//                                   : 'From: ${controller.startDate.value!.toLocal().toString().split(' ')[0]}'),
//                             )),
//                       ),
//                       const SizedBox(width: 12),
//                       Expanded(
//                         child: Obx(() => ElevatedButton(
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: Colors.blue[400],
//                               ),
//                               onPressed: () => _pickDate(context, false),
//                               child: Text(controller.endDate.value == null
//                                   ? 'End Date'
//                                   : 'To: ${controller.endDate.value!.toLocal().toString().split(' ')[0]}'),
//                             )),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 16),

//                   /// Itinerary Plan
//                   const Text(
//                     "Itinerary Plan",
//                     style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                         color: Colors.black),
//                   ),
//                   Obx(() {
//                     final days = _calculateTripDays();
//                     return Column(
//                       children: List.generate(days, (index) {
//                         return Card(
//                           color: Colors.white.withOpacity(0.85),
//                           margin: const EdgeInsets.symmetric(vertical: 6),
//                           child: ListTile(
//                             title: Text('Day ${index + 1}'),
//                             subtitle: const Text('No activities added yet'),
//                             trailing: const Icon(Icons.edit),
//                             onTap: () {
//                               // Add your itinerary logic here
//                             },
//                           ),
//                         );
//                       }),
//                     );
//                   }),
//                   const SizedBox(height: 16),

//                   /// Weather Forecast Button
//                   const Text(
//                     "Weather Forecast",
//                     style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 18,
//                         color: Colors.black),
//                   ),
//                   const SizedBox(height: 10),
//                   Center(
//                     child: GestureDetector(
//                       onTap: () => Get.to(() => WeatherHome()),
//                       child: Container(
//                         height: 50,
//                         width: 280,
//                         padding: const EdgeInsets.all(12),
//                         decoration: BoxDecoration(
//                           color: Colors.blue[600],
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: const Text(
//                           'Click to see Weather',
//                           style: TextStyle(
//                               fontFamily: 'bold',
//                               color: Colors.white,
//                               fontSize: 18),
//                           textAlign: TextAlign.center,
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 30),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Future<void> _pickDate(BuildContext context, bool isStart) async {
//     final controller = Get.find<PlanController>();
//     final selected = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime(2024),
//       lastDate: DateTime(2030),
//     );
//     if (selected != null) {
//       if (isStart) {
//         controller.startDate.value = selected;
//       } else {
//         controller.endDate.value = selected;
//       }
//     }
//   }

//   int _calculateTripDays() {
//     final controller = Get.find<PlanController>();
//     if (controller.startDate.value != null &&
//         controller.endDate.value != null) {
//       return controller.endDate.value!
//               .difference(controller.startDate.value!)
//               .inDays +
//           1;
//     }
//     return 0;
//   }
// }

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

// class PlanController extends GetxController {
//   var tripTitle = ''.obs;
//   var selectedPlaces = <String>[].obs;
//   var startDate = Rxn<DateTime>();
//   var endDate = Rxn<DateTime>();

//   // 7-day itinerary controllers and published texts
//   final itineraryControllers = List.generate(7, (_) => TextEditingController());
//   var publishedItinerary = List.generate(7, (_) => ''.obs);

//   @override
//   void onClose() {
//     for (var c in itineraryControllers) {
//       c.dispose();
//     }
//     super.onClose();
//   }
// }

class PlanScreen extends StatelessWidget {
  final PlanController controller = Get.put(PlanController());

  final List<String> availablePlaces = [
    'Pashupatinath Temple',
    'Swayambhunath',
    'Pokhara Lakeside',
    'Lumbini Garden',
    'Mount Everest Viewpoint',
    'Gadhi mai',
    'Janakpur'
  ];

  PlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      extendBodyBehindAppBar: false,
      backgroundColor: Colors.blue.withOpacity(0.8),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.blue.withOpacity(0.8),
        elevation: 0,
        title: const Text(
          'Plan Your Trip',
          style: TextStyle(fontFamily: 'bold'),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // Blur glass effect background
          Container(
            height: screenHeight,
            width: screenWidth,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.yellow.shade200.withOpacity(0.3),
                  Colors.white.withOpacity(0.15),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 15.0, sigmaY: 15.0),
            child: Container(
              color: Colors.transparent,
            ),
          ),

          // Main content
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Trip Title
                  Obx(() => TextField(
                        style: const TextStyle(color: Colors.black),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white.withOpacity(0.85),
                          labelText: 'Trip Title',
                          labelStyle: const TextStyle(color: Colors.black87),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        controller: TextEditingController(
                            text: controller.tripTitle.value),
                        onChanged: (val) => controller.tripTitle.value = val,
                      )),
                  const SizedBox(height: 20),

                  // Select Places
                  const Text(
                    "Select Places to Visit",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.black87),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: availablePlaces.map((place) {
                      return Obx(() {
                        final isSelected =
                            controller.selectedPlaces.contains(place);
                        return FilterChip(
                          backgroundColor: Colors.white.withOpacity(0.85),
                          selectedColor: Colors.blueAccent,
                          label: Text(place),
                          labelStyle: TextStyle(
                              color:
                                  isSelected ? Colors.white : Colors.black87),
                          selected: isSelected,
                          onSelected: (_) {
                            if (isSelected) {
                              controller.selectedPlaces.remove(place);
                            } else {
                              controller.selectedPlaces.add(place);
                            }
                          },
                        );
                      });
                    }).toList(),
                  ),
                  const SizedBox(height: 20),

                  // Select Dates
                  const Text(
                    "Select Travel Dates",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.black87),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Obx(() => ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue[400],
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                              ),
                              onPressed: () => _pickDate(context, true),
                              child: Text(
                                controller.startDate.value == null
                                    ? 'Start Date'
                                    : 'From: ${_formatDate(controller.startDate.value!)}',
                                style: const TextStyle(fontSize: 16),
                              ),
                            )),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Obx(() => ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue[400],
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                              ),
                              onPressed: () => _pickDate(context, false),
                              child: Text(
                                controller.endDate.value == null
                                    ? 'End Date'
                                    : 'To: ${_formatDate(controller.endDate.value!)}',
                                style: const TextStyle(fontSize: 16),
                              ),
                            )),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Itinerary Plan with 7 days inputs
                  const Text(
                    "Itinerary Plan (7 Days)",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.black87),
                  ),
                  const SizedBox(height: 8),

                  ...List.generate(7, (index) {
                    return Obx(() {
                      return Card(
                        color: Colors.white.withOpacity(0.85),
                        margin: const EdgeInsets.symmetric(
                            vertical: 6, horizontal: 0),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Day ${index + 1}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.w700, fontSize: 16),
                              ),
                              const SizedBox(height: 6),
                              TextFormField(
                                controller:
                                    controller.itineraryControllers[index],
                                maxLines: 3,
                                decoration: InputDecoration(
                                  hintText:
                                      'Write your plan for day ${index + 1}',
                                  filled: true,
                                  fillColor: Colors.white,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  suffixIcon: IconButton(
                                    icon: const Icon(Icons.publish),
                                    tooltip:
                                        'Publish plan for Day ${index + 1}',
                                    onPressed: () {
                                      controller
                                              .publishedItinerary[index].value =
                                          controller
                                              .itineraryControllers[index].text
                                              .trim();
                                      FocusScope.of(context).unfocus();
                                    },
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),

                              // Show published itinerary if any
                              if (controller
                                  .publishedItinerary[index].isNotEmpty)
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: Colors.blue[50],
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    controller.publishedItinerary[index].value,
                                    style: const TextStyle(
                                      fontStyle: FontStyle.italic,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    });
                  }),

                  const SizedBox(height: 24),

                  // Weather Forecast Button
                  const Text(
                    "Weather Forecast",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.black87),
                  ),
                  const SizedBox(height: 12),
                  Center(
                    child: GestureDetector(
                      onTap: () => Get.to(() => WeatherHome()),
                      child: Container(
                        height: 50,
                        width: 280,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.blue[600],
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.shade300.withOpacity(0.7),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: const Text(
                          'Click to see Weather',
                          style: TextStyle(
                              fontFamily: 'bold',
                              color: Colors.white,
                              fontSize: 20),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickDate(BuildContext context, bool isStart) async {
    final controller = Get.find<PlanController>();
    final selected = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );
    if (selected != null) {
      if (isStart) {
        controller.startDate.value = selected;
      } else {
        controller.endDate.value = selected;
      }
    }
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${_twoDigits(date.month)}-${_twoDigits(date.day)}';
  }

  String _twoDigits(int n) {
    return n.toString().padLeft(2, '0');
  }
}
