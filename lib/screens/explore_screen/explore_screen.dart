// ignore_for_file: use_key_in_widget_constructors, unnecessary_import, unused_element, unused_local_variable, prefer_const_constructors, unused_import, library_private_types_in_public_api, duplicate_import, avoid_print

import 'package:darshannepal/common_widget/explorefearuted.dart';
import 'package:darshannepal/common_widget/explrtitle.dart';
import 'package:darshannepal/common_widget/exporeScreenTitle.dart';
import 'package:darshannepal/common_widget/searchOption.dart';
import 'package:darshannepal/common_widget/searchbox.dart';
import 'package:darshannepal/consts/colors.dart';
import 'package:darshannepal/consts/consts.dart';
import 'package:darshannepal/consts/lists.dart';
import 'package:darshannepal/controller/explore_controller.dart';
import 'package:darshannepal/controller/wishlist_controller.dart';
import 'package:darshannepal/screens/explore_screen/place_details_screen.dart';
import 'package:darshannepal/screens/search%20screen/search_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ExploreScreen extends StatefulWidget {
  @override
  _ExploreScreenState createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final ExploreController controller = Get.put(ExploreController());
  late WishlistController wishlistController;

  @override
  void initState() {
    super.initState();
    final box = GetStorage();
    final token = box.read('token') ?? '';
    wishlistController = Get.put(WishlistController(token));

    controller.fetchPlaces();
    wishlistController.fetchWishlist();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.blue.withOpacity(0.8),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          'Explore Nepal',
          style: TextStyle(fontFamily: 'bold', color: Colors.white),
        ),
        backgroundColor: const Color(0xFF0D6EFD).withOpacity(0.8),
        elevation: 0,
      ),
      body: Stack(
        children: [
          // Glassmorphic background
          Container(
            height: screenHeight,
            width: screenWidth,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.yellow.withOpacity(0.25),
                  Colors.white.withOpacity(0.15),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 18.0, sigmaY: 18.0),
            child: Container(
              color: Colors.transparent,
            ),
          ),

          // Main Content
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () async {
                      await controller.fetchAllPlacesForSearch();
                      Get.to(() => SearchScreen(place: controller.places));
                    },
                    child: buildSearchBox(),
                  ),
                  buildSectionTitle('Featured Destinations'),
                  Obx(() => buildFeaturedList(controller.featuredPlaces)),
                  buildSectionTitle('Popular with Locals'),
                  Obx(() => buildFeaturedList(controller.popularPlaces)),
                  buildSectionTitle('Hidden Gems'),
                  Obx(() => buildFeaturedList(controller.hiddenPlaces)),
                  buildSectionTitle('Festivals & Events'),
                  Obx(() => buildFeaturedList(controller.festivalPlaces)),
                  buildSectionTitle('Cultural Experiences'),
                  Obx(() => buildFeaturedList(controller.culturalPlaces)),
                  buildSectionTitle('Famous with Name'),
                  Obx(() => buildFeaturedList(controller.famousNamePlaces)),
                  buildSectionTitle('Popular in World'),
                  Obx(() => buildFeaturedList(controller.worldPopularPlaces)),
                  buildSectionTitle('Mentioned in World Heritage'),
                  Obx(() => buildFeaturedList(controller.heritagePlaces)),
                  buildSectionTitle('Popular Lake'),
                  Obx(() => buildFeaturedList(controller.lakePlaces)),
                  buildSectionTitle('National Park'),
                  Obx(() => buildFeaturedList(controller.parkPlaces)),
                  buildSectionTitle('Famous Food'),
                  Obx(() => buildFeaturedList(controller.foodPlaces)),
                  buildSectionTitle('Future Construction'),
                  Obx(() => buildFeaturedList(controller.futurePlaces)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildFeaturedList(List places) {
    if (places.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 10),
        child: Center(child: Text("No data available")),
      );
    }

    return SizedBox(
      height: 315,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: places.length,
        itemBuilder: (context, index) {
          final place = places[index];
          return GestureDetector(
            onTap: () {
              Get.to(() => PlaceDetailScreen(place: place));
            },
            child: Container(
              width: 210,
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade300,
                    blurRadius: 3,
                    offset: const Offset(1, 1),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (place['images'] != null &&
                        place['images'] is List &&
                        place['images'].isNotEmpty &&
                        place['images'][0]['image'] != null &&
                        place['images'][0]['image'].toString().isNotEmpty)
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(12)),
                            child: Image.network(
                              place['images'][0]['image'],
                              height: 150,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            top: 10,
                            right: 10,
                            child: Obx(() {
                              bool isFavorite = wishlistController.wishlist
                                  .any((item) => item['id'] == place['id']);
                              return GestureDetector(
                                onTap: () async {
                                  await wishlistController.toggleFavorite(
                                    place['id'],
                                    place,
                                  );
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color:
                                        isFavorite ? Colors.red : Colors.blue,
                                    shape: BoxShape.circle,
                                  ),
                                  padding: const EdgeInsets.all(6),
                                  child: Icon(
                                    isFavorite
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              );
                            }),
                          ),
                        ],
                      ),
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 0),
                      child: Text(
                        place['title'] ?? '',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 0, vertical: 4),
                      child: Text(
                        place['address'] ?? '',
                        style:
                            const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 0, 8),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget buildSearchBox() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
          color: Colors.white.withOpacity(0.9),
        ),
        child: const Row(
          children: [
            Icon(Icons.search, color: Colors.grey),
            SizedBox(width: 8),
            Text(
              'Search places...',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
