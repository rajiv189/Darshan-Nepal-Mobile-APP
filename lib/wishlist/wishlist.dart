// ignore_for_file: use_key_in_widget_constructors, prefer_const_constructors, unnecessary_import

import 'package:darshannepal/consts/consts.dart';
import 'package:darshannepal/controller/wishlist_controller.dart';
import 'package:darshannepal/screens/explore_screen/place_details_screen.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class WishlistScreen extends StatelessWidget {
  final WishlistController wishlistController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightGrey,
      appBar: AppBar(
        title: const Text('Your Favourite Box'),
        backgroundColor: Colors.blue,
      ),
      body: Obx(() {
        if (wishlistController.wishlist.isEmpty) {
          return const Center(child: Text('No favorites yet.'));
        }

        return ListView.builder(
          itemCount: wishlistController.wishlist.length,
          itemBuilder: (context, index) {
            final place =
                Map<String, dynamic>.from(wishlistController.wishlist[index]);

            // Extract image URL from nested structure safely
            String imageUrl = 'https://via.placeholder.com/150';
            if (place['images'] != null &&
                place['images'] is List &&
                place['images'].isNotEmpty) {
              final rawPath = place['images'][0]['image'].toString();
              imageUrl = rawPath.startsWith('http')
                  ? rawPath
                  : 'http://10.0.2.2:8000$rawPath';
            }

            return ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  imageUrl,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.image_not_supported),
                ),
              ),
              title: Text(place['title'] ?? 'Unknown Place'),
              subtitle: Text(place['address'] ?? ''),
              trailing: IconButton(
                icon: const Icon(Icons.remove_circle_outline),
                onPressed: () async {
                  await wishlistController.toggleFavorite(
                    place['id'],
                    place,
                  );
                },
              ),
              onTap: () {
                // Navigate to detail screen with cleaned place data
                place['images'] = (place['images'] as List<dynamic>).map((img) {
                  final path = img['image'].toString();
                  return {
                    ...Map<String, dynamic>.from(img),
                    'image': path.startsWith('http')
                        ? path
                        : 'http://10.0.2.2:8000$path'
                  };
                }).toList();

                Get.to(() => PlaceDetailScreen(place: place));
              },
            );
          },
        );
      }),
    );
  }
}
