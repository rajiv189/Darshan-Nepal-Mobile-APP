// ignore_for_file: duplicate_import, avoid_print

import 'dart:convert';
import 'package:darshannepal/wishlist/api_service.dart';
import 'package:get/get.dart';
//import 'api_service.dart'; // your API service

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
//import '../services/api_service.dart';

class WishlistController extends GetxController {
  final ApiService apiService = ApiService();

  var wishlist = <Map<String, dynamic>>[].obs;
  var notifications = <Map<String, dynamic>>[].obs;
  var wishlistCount = 0.obs;
  var notificationCount = 0.obs;

  late String token; // Ensure this is set during login/signup

  WishlistController(String tokenParam) {
    token = tokenParam;
    fetchWishlist();
    fetchNotifications();
  }

  Future<void> fetchWishlist() async {
    try {
      final response = await apiService.getWishlist(token);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as List;
        wishlist.value =
            data.map((e) => e['place'] as Map<String, dynamic>).toList();
        wishlistCount.value = wishlist.length;
      }
    } catch (e) {
      debugPrint('Error fetching wishlist: $e');
    }
  }

  Future<void> fetchNotifications() async {
    try {
      final response = await apiService.getNotifications(token);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as List;
        notifications.value =
            data.map((e) => e as Map<String, dynamic>).toList();
        notificationCount.value = notifications.length;
      }
    } catch (e) {
      debugPrint('Error fetching notifications: $e');
    }
  }

  Future<void> toggleFavorite(
      int placeId, Map<String, dynamic> placeData) async {
    // print('Toggle favorite called with token: $token');
    try {
      // Make sure to pass the token properly from your controller field
      final response = await apiService.toggleWishlist(placeId, token);
      // print('Response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        final bool isNowFavorite = responseData['favorite'] ?? false;

        if (isNowFavorite) {
          // Add the place to wishlist if not already there
          if (!wishlist.any((item) => item['id'] == placeId)) {
            wishlist.add(placeData);
            wishlistCount.value = wishlist.length;

            // Add a notification entry
            notifications.add({
              'id': DateTime.now().millisecondsSinceEpoch,
              'place': placeData,
            });
            notificationCount.value = notifications.length;
          }
        } else {
          // Remove place from wishlist
          wishlist.removeWhere((item) => item['id'] == placeId);
          wishlistCount.value = wishlist.length;

          // Remove corresponding notification(s)
          notifications.removeWhere((item) =>
              (item['place']?['id'] == placeId) || (item['id'] == placeId));
          notificationCount.value = notifications.length;
        }
      } else {
        debugPrint(
            'Failed to toggle favorite. Status code: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Error toggling favorite: $e');
    }
  }

  Future<void> markNotificationRead(int notificationId) async {
    try {
      final response =
          await apiService.markNotificationRead(notificationId, token);
      if (response.statusCode == 200) {
        notifications.removeWhere((n) => n['id'] == notificationId);
        notificationCount.value = notifications.length;
      }
    } catch (e) {
      debugPrint('Error marking notification as read: $e');
    }
  }

  void addNotification(Map<String, dynamic> place) {
    notifications.add(place);
  }

  // void removeNotification(int index) {
  //   if (index >= 0 && index < notifications.length) {
  //     notifications.removeAt(index);
  //   }
  // }

  void removeNotification(int index) {
    if (index >= 0 && index < notifications.length) {
      notifications.removeAt(index);
      notificationCount.value = notifications.length;
    }
  }
}
