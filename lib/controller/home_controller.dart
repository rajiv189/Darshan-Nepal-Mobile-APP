// ignore_for_file: duplicate_import, unused_import, unused_element, avoid_print

import 'dart:convert';
import 'package:darshannepal/screens/cityScreen/api_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:location/location.dart';
import 'package:url_launcher/url_launcher.dart';
//import '../services/api_service.dart'; // update path if needed

class HomeController extends GetxController {
  final ApiService apiService = ApiService();

  var currentNavIndex = 0.obs;
  RxString selectedCity = 'All'.obs;
  RxString selectedLanguage = 'English'.obs;
  RxString selectedCategory = 'All'.obs;
  var places = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchAllPlaces();
  }

  void fetchAllPlaces() async {
    try {
      final List<dynamic> data = await apiService.getPlaces();
      places.value = data.cast<Map<String, dynamic>>();
    } catch (e) {
      debugPrint('Error fetching all places: $e');
    }
  }

  void fetchPlacesByTag(String tag) async {
    if (tag == 'All') {
      fetchAllPlaces();
      return;
    }

    try {
      final List<dynamic> data = await apiService.getPlaces(tag: tag);
      places.value = data.cast<Map<String, dynamic>>();
    } catch (e) {
      debugPrint('Error fetching places by tag: $e');
    }
  }

  void fetchPlacesByCity(String cityName) async {
    try {
      final List<dynamic> data = await apiService.getPlacesByCity(cityName);
      places.value = data.cast<Map<String, dynamic>>();
    } catch (e) {
      debugPrint('Error fetching city places: $e');
    }
  }

  // Future<void> sendEmergencyAlert() async {
  //   final loc = Location();
  //   final hasPermission = await loc.hasPermission();
  //   if (hasPermission == PermissionStatus.denied) {
  //     await loc.requestPermission();
  //   }

  //   final currentLocation = await loc.getLocation();
  //   final message = Uri.encodeComponent("🚨 Emergency Alert!\n"
  //       "I need help. My current location is:\n"
  //       "https://maps.google.com/?q=${currentLocation.latitude},${currentLocation.longitude}");

  //   final phoneNumbers = ['tel:1000', 'sms:+9779812345678?body=$message'];

  //   for (String number in phoneNumbers) {
  //     if (await canLaunchUrl(Uri.parse(number))) {
  //       await launchUrl(Uri.parse(number));
  //     }
  //   }
  // }

  // Future<void> sendEmergencyAlert() async {
  //   final loc = Location();

  //   // Request location permission
  //   var permission = await loc.hasPermission();
  //   if (permission == PermissionStatus.denied) {
  //     permission = await loc.requestPermission();
  //     if (permission != PermissionStatus.granted) {
  //       Get.snackbar('Permission Denied', 'Location permission is required');
  //       return;
  //     }
  //   }

  //   final currentLocation = await loc.getLocation();

  //   final message = Uri.encodeComponent("🚨 Emergency Alert!\n"
  //       "I need help. My current location is:\n"
  //       "https://maps.google.com/?q=${currentLocation.latitude},${currentLocation.longitude}");

  //   // You can add more numbers here
  //   final List<String> phoneNumbers = [
  //     '+9779824278061',
  //     '1'
  //   ]; // Replace with actual emergency contact

  //   for (String number in phoneNumbers) {
  //     final smsUri = Uri.parse("sms:$number?body=$message");

  //     if (await canLaunchUrl(smsUri)) {
  //       await launchUrl(smsUri);
  //     } else {
  //       Get.snackbar('Failed', 'Could not launch SMS to $number');
  //     }
  //   }
  // }

  // Future<void> sendEmergencyAlert() async {
  //   final loc = Location();

  //   try {
  //     // Check and request location permission
  //     var permission = await loc.hasPermission();
  //     if (permission == PermissionStatus.denied) {
  //       permission = await loc.requestPermission();
  //       if (permission != PermissionStatus.granted) {
  //         Get.snackbar('Permission Denied', 'Location permission is required.');
  //         return;
  //       }
  //     }

  //     // Get current location
  //     final currentLocation = await loc.getLocation();

  //     // Build emergency message
  //     final message = Uri.encodeComponent("🚨 Emergency Alert!\n"
  //         "I need help. My current location is:\n"
  //         "https://maps.google.com/?q=${currentLocation.latitude},${currentLocation.longitude}");

  //     // List of emergency numbers (police, family)
  //     final List<String> phoneNumbers = [
  //       '+9779824278061',
  //       '1'
  //     ]; // Customize as needed

  //     // Send SMS via launcher
  //     for (String number in phoneNumbers) {
  //       final Uri smsUri = Uri.parse("sms:$number?body=$message");

  //       if (await canLaunchUrl(smsUri)) {
  //         print("Launching SMS to $number...");
  //         await launchUrl(smsUri,
  //             mode: LaunchMode.externalApplication); // ✅ Use external mode
  //       } else {
  //         Get.snackbar('Failed', 'Could not launch SMS to $number');
  //       }
  //     }
  //   } catch (e) {
  //     print("Emergency Alert Error: $e");
  //     Get.snackbar('Error', 'Something went wrong while sending alert');
  //   }
  // }

  Future<void> sendEmergencyAlert() async {
    final loc = Location();

    try {
      // Check and request permission
      var permission = await loc.hasPermission();
      if (permission == PermissionStatus.deniedForever) {
        Get.snackbar('Permission Denied',
            'Location permission is permanently denied. Please enable it from app settings.');
        return;
      }
      if (permission == PermissionStatus.denied) {
        permission = await loc.requestPermission();
        if (permission != PermissionStatus.granted) {
          Get.snackbar('Permission Denied', 'Location permission is required.');
          return;
        }
      }

      // Get current location
      final currentLocation = await loc.getLocation();

      final rawMessage =
          "🚨 Emergency Alert!\nI need help!\nMy location:\nhttps://maps.google.com/?q=${currentLocation.latitude},${currentLocation.longitude}";
      final message = Uri.encodeComponent(rawMessage);

      final List<String> phoneNumbers = ['+9779824278061', '100'];

      for (String number in phoneNumbers) {
        final Uri smsUri = Uri.parse("sms:$number?body=$message");

        if (await canLaunchUrl(smsUri)) {
          await launchUrl(smsUri, mode: LaunchMode.externalApplication);
          Get.snackbar('Success', 'Emergency message launched for $number');
        } else {
          Get.snackbar('Failed', 'Could not launch SMS to $number');
        }
      }
    } catch (e) {
      print("Emergency Alert Error: $e");
      Get.snackbar('Error', 'Something went wrong while sending alert');
    }
  }

  Future<void> sendSms(String number, String message) async {
    final Uri smsUri = Uri.parse("sms:$number?body=$message");

    try {
      if (await canLaunchUrl(smsUri)) {
        await launchUrl(smsUri, mode: LaunchMode.externalApplication);
      } else {
        Get.snackbar('Error', 'SMS not supported on this device');
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to send SMS: $e');
    }
  }
}
