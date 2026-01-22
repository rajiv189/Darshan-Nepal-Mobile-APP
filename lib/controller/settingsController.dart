// ignore_for_file: file_names, duplicate_import, unused_import

import 'package:darshannepal/consts/consts.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

// class SettingsController extends GetxController {
//   final storage = GetStorage();

//   RxBool isDarkMode = false.obs;
//   RxBool notificationsEnabled = true.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     // Load persisted settings or defaults
//     isDarkMode.value = storage.read('isDarkMode') ?? false;
//     notificationsEnabled.value = storage.read('notificationsEnabled') ?? true;
//   }

//   void toggleDarkMode(bool val) {
//     isDarkMode.value = val;
//     storage.write('isDarkMode', val);
//     Get.changeThemeMode(val ? ThemeMode.dark : ThemeMode.light);
//   }

//   void toggleNotifications(bool val) {
//     notificationsEnabled.value = val;
//     storage.write('notificationsEnabled', val);
//
//   }

//   void logout() {
//     // Clear user session / auth tokens here, then navigate to login
//     storage.erase(); // Clear all storage or selectively remove user data
//     Get.offAllNamed('/login'); // Your login route
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class SettingsController extends GetxController {
//   var notificationsEnabled = false.obs;
//   var isDarkMode = false.obs;

//   void toggleNotifications(bool value) {
//     notificationsEnabled.value = value;
//     // Optional: save preference using GetStorage or SharedPreferences
//     Get.snackbar("Notification", value ? "Enabled" : "Disabled");
//   }

//   void toggleDarkMode(bool value) {
//     isDarkMode.value = value;
//     Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
//   }

//   void logout() {
//     // Your logout logic
//     Get.offAllNamed('/login'); // for example
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class SettingsController extends GetxController {
  final box = GetStorage();

  var notificationsEnabled = false.obs;
  var isDarkMode = false.obs;

  @override
  void onInit() {
    notificationsEnabled.value = box.read('notifications') ?? false;
    isDarkMode.value = box.read('darkMode') ?? false;

    // Set the app theme on startup
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);

    super.onInit();
  }

  void toggleNotifications(bool value) {
    notificationsEnabled.value = value;
    box.write('notifications', value);
    Get.snackbar("Notification", value ? "Enabled" : "Disabled");
  }

  void toggleDarkMode(bool value) {
    isDarkMode.value = value;
    box.write('darkMode', value);
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }

  void logout() {
    // Clear storage or token here
    Get.offAllNamed('/login');
  }
}
