// ignore_for_file: prefer_const_constructors, use_key_in_widget_constructors

import 'package:darshannepal/consts/colors.dart';
import 'package:darshannepal/controller/wishlist_controller.dart';
import 'package:darshannepal/screens/explore_screen/place_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
//import '../controllers/wishlist_controller.dart'; // Update the path as per your structure

class NotificationsScreen extends StatelessWidget {
  final WishlistController wishlistController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightGrey,
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: Colors.blue,
      ),
      body: Obx(() {
        final notifications = wishlistController.notifications;

        if (notifications.isEmpty) {
          return const Center(
            child: Text(
              'No new notifications.',
              style: TextStyle(fontSize: 16),
            ),
          );
        }

        return ListView.builder(
          itemCount: notifications.length,
          itemBuilder: (context, index) {
            final notification = notifications[index];
            final place =
                Map<String, dynamic>.from(notification['place'] ?? {});

            // Handle image resolution
            String imageUrl = 'https://via.placeholder.com/150';
            if (place.containsKey('images') &&
                place['images'] is List &&
                place['images'].isNotEmpty) {
              String rawPath = place['images'][0]['image'].toString();
              imageUrl = rawPath.startsWith('http')
                  ? rawPath
                  : 'http://10.0.2.2:8000$rawPath';
            }

            final title = place['title'] ?? 'Unknown Place';
            final message = notification['message'] ?? 'No message';

            return Dismissible(
              key: Key(notification['id'].toString()),
              direction: DismissDirection.endToStart,
              background: Container(
                color: Colors.red,
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: const Icon(Icons.delete, color: Colors.white),
              ),
              onDismissed: (_) {
                wishlistController.removeNotification(index);
              },
              child: ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(imageUrl),
                  onBackgroundImageError: (_, __) => const Icon(Icons.error),
                ),
                title: Text(title),
                subtitle: Text(message),
                trailing: const Icon(Icons.favorite, color: Colors.red),
                onTap: () {
                  wishlistController.removeNotification(index);
                  Get.to(() => PlaceDetailScreen(place: place));
                },
              ),
            );
          },
        );
      }),
    );
  }
}
