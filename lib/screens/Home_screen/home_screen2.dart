// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, duplicate_import, unused_import, dead_code, unused_label, unused_local_variable, unnecessary_import

import 'dart:ui';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:darshannepal/common_widget/home_category_button.dart';
import 'package:darshannepal/consts/colors.dart';
import 'package:darshannepal/consts/consts.dart';
import 'package:darshannepal/consts/lists.dart';
import 'package:darshannepal/consts/lists.dart';
import 'package:darshannepal/consts/lists.dart';
import 'package:darshannepal/consts/styles.dart';
import 'package:darshannepal/controller/home_controller.dart';
import 'package:darshannepal/controller/wishlist_controller.dart';
import 'package:darshannepal/screens/cityScreen/cityScreen.dart';
import 'package:darshannepal/screens/drawer%20screen/help_screen.dart';
import 'package:darshannepal/screens/drawer%20screen/support_screen.dart';
import 'package:darshannepal/screens/explore_screen/place_details_screen.dart';
import 'package:darshannepal/wishlist/notification_screen.dart';
import 'package:flutter/material.dart';

// home_screen2.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';

// Import your controllers, models, and screens here
// import 'package:your_app/controllers/home_controller.dart';
// import 'package:your_app/controllers/wishlist_controller.dart';
// import 'package:your_app/views/screens/...';

class HomeScreen2 extends StatelessWidget {
  HomeScreen2({super.key});

  final box = GetStorage();
  late final String token = box.read('token') ?? '';
  late final WishlistController wishlistController =
      Get.put(WishlistController(token));

  final controller = Get.put(HomeController());
  final categories = ['All', 'Popular', 'Famous', 'Recommended'];
  final cities = ['Kathmandu', 'Pokhara', 'Terai', 'Chitwan', 'Lumbini'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: false,
      backgroundColor: Colors.blue.withOpacity(0.8),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.white),
          title: Text(
            'Nepal Darshan',
            style: GoogleFonts.dancingScript(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            Obx(() {
              return Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.notifications, color: Colors.white),
                    onPressed: () => Get.to(() => NotificationsScreen()),
                  ),
                  if (wishlistController.notificationCount.value > 0)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '${wishlistController.notificationCount.value}',
                          style: const TextStyle(
                              color: Colors.white, fontSize: 12),
                        ),
                      ),
                    )
                ],
              );
            })
          ],
        ),
      ),
      drawer: Drawer(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              DrawerHeader(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF6A11CB), // purple-ish
                      Color(0xFF2575FC), // blue-ish
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 42,
                      backgroundImage: AssetImage(icAppLogo),
                      backgroundColor: Colors.transparent,
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Nepal Darshan',
                      style: GoogleFonts.dancingScript(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const Text(
                "Select Language",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              Obx(() => DropdownButton<String>(
                    value: controller.selectedLanguage.value,
                    isExpanded: true,
                    items: ['English', 'Nepali', 'Chinese']
                        .map((lang) => DropdownMenuItem(
                              value: lang,
                              child: Text(lang),
                            ))
                        .toList(),
                    onChanged: (value) {
                      controller.selectedLanguage.value = value!;
                      if (value == 'English') {
                        Get.updateLocale(const Locale('en', 'US'));
                      } else if (value == 'Nepali') {
                        Get.updateLocale(const Locale('ne', 'NP'));
                      } else if (value == 'Chinese') {
                        Get.updateLocale(const Locale('zh', 'CN'));
                      }
                    },
                  )),
              const SizedBox(height: 20),
              _buildDrawerTile(
                icon: Icons.notifications,
                title: 'Notifications',
                subtitle: 'Check updates and alerts',
                onTap: () => Get.to(() => NotificationsScreen()),
              ),
              _buildDrawerTile(
                icon: Icons.help_outline,
                title: 'Help',
                subtitle: 'Frequently asked questions',
                onTap: () => Get.to(() => HelpScreen()),
              ),
              _buildDrawerTile(
                icon: Icons.support_agent,
                title: 'Support',
                subtitle: 'Contact our team',
                onTap: () => Get.to(() => SupportScreen()),
              ),
              // _buildDrawerTile(
              //   icon: Icons.warning,
              //   title: 'Emergency',
              //   subtitle: 'Emergency Alerts',
              //   onTap: () => Get.to(() => _showEmergencyDialog(context)),
              // ),

              _buildDrawerTile(
                icon: Icons.warning,
                title: 'Emergency',
                subtitle: 'Emergency Alerts',
                onTap: () {
                  Navigator.pop(context); // Optional: closes drawer
                  _showEmergencyDialog(context); // Show the dialog
                },
              ),
            ],
          ),
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.withOpacity(0.4), Colors.purple.shade200],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
            child: Container(
              color: Colors.black.withOpacity(0.2),
            ),
          ),
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CarouselSlider.builder(
                    itemCount: slidersList.length,
                    itemBuilder: (context, index, realIndex) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                          child: Image.asset(
                            slidersList[index],
                            fit: BoxFit.fill,
                            width: 370,
                          ),
                        ),
                      );
                    },
                    options: CarouselOptions(
                      aspectRatio: 16 / 9,
                      autoPlay: true,
                      height: 150,
                      enlargeCenterPage: true,
                      viewportFraction: 0.9,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text('Category by Cities',
                      style: TextStyle(fontFamily: 'bold', fontSize: 20)),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 60,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: cities.length,
                      itemBuilder: (context, index) {
                        final city = cities[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6.0),
                          child: ActionChip(
                            label: Text(city),
                            onPressed: () => Get.to(
                              () => CityPlacesScreen(cityName: city),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text('Browse by Tags',
                      style: TextStyle(fontFamily: 'bold', fontSize: 20)),
                  const SizedBox(height: 15),
                  Obx(
                    () => SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: categories.map((category) {
                          final isSelected =
                              controller.selectedCategory.value == category;
                          return Padding(
                            padding: const EdgeInsets.only(right: 10.0),
                            child: GestureDetector(
                              onTap: () {
                                controller.selectedCategory.value = category;
                                controller.fetchPlacesByTag(category);
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 10),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? const Color(0xFF2E2C4D)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: isSelected
                                        ? const Color(0xFF2E2C4D)
                                        : Colors.grey.shade400,
                                  ),
                                ),
                                child: Text(
                                  category,
                                  style: TextStyle(
                                    color: isSelected
                                        ? Colors.white
                                        : Colors.grey.shade800,
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Obx(() {
                    final places = controller.places;
                    if (places.isEmpty) {
                      return const Center(child: Text('No places found.'));
                    }

                    return GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: places.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 0.8,
                      ),
                      itemBuilder: (context, index) {
                        final place = places[index];
                        final placeId = place['id'];
                        final imageUrl = (place['images'] != null &&
                                place['images'].isNotEmpty)
                            ? place['images'][0]['image']
                            : 'https://via.placeholder.com/300';
                        final isFavourite = wishlistController.wishlist
                            .any((item) => item['id'] == placeId);

                        return GestureDetector(
                          onTap: () => Get.to(
                              () => PlaceDetailScreen(place: Map.from(place))),
                          child: Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 3,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Stack(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: Image.network(
                                          imageUrl,
                                          width: double.infinity,
                                          height: 120,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error, _) =>
                                              const Icon(Icons.broken_image),
                                        ),
                                      ),
                                      // Positioned(
                                      //   top: 8,
                                      //   right: 8,
                                      //   child: GestureDetector(
                                      //     onTap: () => wishlistController
                                      //         .toggleFavorite(placeId, place),
                                      //     child: Icon(
                                      //       isFavourite
                                      //           ? Icons.favorite
                                      //           : Icons.favorite_border,
                                      //       color: isFavourite
                                      //           ? Colors.red
                                      //           : Colors.grey,
                                      //     ),
                                      //   ),
                                      // ),

                                      Positioned(
                                        top: 8,
                                        right: 8,
                                        child: Obx(() {
                                          bool isFavourite = wishlistController
                                              .wishlist
                                              .any((item) =>
                                                  item['id'] == placeId);

                                          return GestureDetector(
                                            onTap: () => wishlistController
                                                .toggleFavorite(placeId, place),
                                            child: Icon(
                                              isFavourite
                                                  ? Icons.favorite
                                                  : Icons.favorite_border,
                                              color: isFavourite
                                                  ? Colors.red
                                                  : Colors.grey,
                                            ),
                                          );
                                        }),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(place['title'] ?? '',
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold)),
                                  Text(
                                    place['address'] ?? '',
                                    style: const TextStyle(
                                        fontSize: 12, color: Colors.grey),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  }),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildDrawerTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: Colors.deepPurple),
        title: Text(title),
        subtitle: Text(subtitle),
        onTap: onTap,
      ),
    );
  }

  void _showEmergencyDialog(BuildContext context) {
    final controller = Get.find<HomeController>();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text("Emergency Alert"),
        content: Text(
            "Are you sure you want to send an emergency message to your contacts?"),
        actions: [
          TextButton(
            child: Text("Cancel"),
            onPressed: () => Navigator.of(ctx).pop(),
          ),
          ElevatedButton(
            child: Text("Yes, Send"),
            onPressed: () async {
              Navigator.of(ctx).pop();
              await controller.sendEmergencyAlert();
            },
          ),
        ],
      ),
    );
  }
}
