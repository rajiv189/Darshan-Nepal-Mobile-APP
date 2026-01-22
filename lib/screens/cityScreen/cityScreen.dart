// ignore_for_file: file_names, use_key_in_widget_constructors, prefer_const_constructors, unnecessary_import, unused_import, unused_label

import 'package:darshannepal/consts/consts.dart';
import 'package:darshannepal/screens/cityScreen/api_services.dart';
import 'package:darshannepal/screens/explore_screen/place_details_screen.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class CityPlacesScreen extends StatelessWidget {
  final String cityName;

  CityPlacesScreen({required this.cityName});

  final ApiService apiService = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightGrey,
      appBar: AppBar(
        title: Text('Places in $cityName'),
        backgroundColor: const Color.fromARGB(255, 47, 36, 197),
        elevation: 0,
      ),
      body: FutureBuilder<List<dynamic>>(
        future: apiService.getPlacesByCity(cityName),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Error loading places'));
          }

          final places = snapshot.data!;
          if (places.isEmpty) {
            return const Center(child: Text('No places found.'));
          }

          return GridView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: places.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.75,
            ),
            itemBuilder: (context, index) {
              // Cast each place to Map<String, dynamic> explicitly
              final dynamic placeDynamic = places[index];
              final Map<String, dynamic> place =
                  Map<String, dynamic>.from(placeDynamic);

              // Fix all image URLs in place['images']
              if (place['images'] != null && place['images'] is List) {
                final List<dynamic> imagesDynamic = place['images'];
                place['images'] = imagesDynamic
                    .map((img) => {
                          ...Map<String, dynamic>.from(img),
                          'image': 'http://10.0.2.2:8000${img['image']}',
                        })
                    .toList();
              }

              // Get first image url safely
              String? imageUrl;
              if (place['images'] != null &&
                  (place['images'] as List).isNotEmpty) {
                imageUrl = place['images'][0]['image'];
              }

              return GestureDetector(
                onTap: () {
                  // Navigate to detail screen with modified place (images fixed)
                  Get.to(() => PlaceDetailScreen(place: place));
                },
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (imageUrl != null)
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(12)),
                          child: Image.network(
                            imageUrl,
                            height: 120,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        )
                      else
                        Container(
                          height: 120,
                          width: double.infinity,
                          color: Colors.grey[300],
                          child: const Icon(Icons.image_not_supported),
                        ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              place['title'] ?? 'No title',
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              place['address'] ?? '',
                              style: const TextStyle(
                                  fontSize: 12, color: Colors.grey),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
