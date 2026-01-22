// ignore_for_file: file_names, unused_element, unused_local_variable, prefer_const_constructors

import 'package:darshannepal/consts/consts.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

Widget buildFilterOptions() {
  final RxString selectedCategory = ''.obs;
  final RxString selectedRegion = ''.obs;

  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Expanded(
          child: Obx(
            () => DropdownButtonFormField<String>(
              value: selectedRegion.value.isEmpty ? null : selectedRegion.value,
              hint: const Text('Select Region'),
              items: ['Kathmandu Valley', 'Terai', 'Pokhara']
                  .map((region) => DropdownMenuItem(
                        value: region,
                        child: Text(region),
                      ))
                  .toList(),
              onChanged: (value) {
                if (value != null) selectedRegion.value = value;
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 8),
              ),
            ),
          ),
        ),
        SizedBox(
          width: 5,
        ),
        //Add a second dropdown for selectedCategory if needed
        Expanded(
          child: Obx(
            () => DropdownButtonFormField<String>(
              value: selectedCategory.value.isEmpty
                  ? null
                  : selectedCategory.value,
              hint: const Text('Select Category'),
              items: ['Festivals & Events', 'Famous with Name', 'Famous Food']
                  .map((category) => DropdownMenuItem(
                        value: category,
                        child: Text(category),
                      ))
                  .toList(),
              onChanged: (value) {
                if (value != null) selectedCategory.value = value;
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 4),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
