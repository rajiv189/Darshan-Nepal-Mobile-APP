// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unnecessary_import, unused_local_variable, unused_import, duplicate_import, use_build_context_synchronously, depend_on_referenced_packages, unused_element, deprecated_member_use

import 'package:darshannepal/consts/colors.dart';
import 'package:darshannepal/consts/consts.dart';
import 'package:darshannepal/consts/strings.dart';
import 'package:darshannepal/consts/strings.dart';
import 'package:darshannepal/controller/auth_controller.dart';
import 'package:darshannepal/controller/imageController.dart';
import 'package:darshannepal/controller/wishlist_controller.dart';
import 'package:darshannepal/screens/Auth_screen/login_screen.dart';
import 'package:darshannepal/screens/Auth_screen/model/profileModel.dart';
import 'package:darshannepal/screens/language%20translator/translator.dart';
import 'package:darshannepal/screens/promotion%20Screen/promotion_screen.dart';
import 'package:darshannepal/screens/setting%20screen/settings.dart';
import 'package:darshannepal/services/storage.dart';
import 'package:darshannepal/wishlist/wishlist.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:image_picker/image_picker.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';
import '../../controller/auth_controller.dart';
import '../../controller/imageController.dart';
import '../../controller/wishlist_controller.dart';

import '../../services/storage.dart';

////////////////////////////////////////////////////////////////

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final imageController = Get.put(ImageController());
  final authController = Get.find<AuthController>();
  final WishlistController wishlistController =
      Get.put(WishlistController(Storage().getString('accessToken')!));

  @override
  Widget build(BuildContext context) {
    final String? accessToken = Storage().getString('accessToken');
    if (accessToken == null) return LoginScreen();

    ProfileModel? user = authController.getUserData();
    wishlistController.fetchWishlist();

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.blue.withOpacity(0.7),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit, color: whiteColor),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (_) => Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListTile(
                      leading: const Icon(Icons.camera_alt),
                      title: const Text("Take a photo"),
                      onTap: () async {
                        Navigator.pop(context);
                        await imageController.pickImageAndUpload(
                            accessToken, ImageSource.camera);
                      },
                    ),
                    ListTile(
                      leading: const Icon(Icons.photo_library),
                      title: const Text("Choose from gallery"),
                      onTap: () async {
                        Navigator.pop(context);
                        await imageController.pickImageAndUpload(
                            accessToken, ImageSource.gallery);
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          // Glassmorphic background
          Container(
            width: screenWidth,
            height: screenHeight,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.yellow.withOpacity(0.2),
                  Colors.white.withOpacity(0.2),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              color: Colors.transparent,
            ),
          ),

          user == null
              ? const Center(child: Text("No user data found"))
              : SafeArea(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Obx(() {
                          final imageFile = imageController.selectedImage.value;
                          return CircleAvatar(
                            radius: 50,
                            backgroundImage: imageFile != null
                                ? FileImage(imageFile)
                                : (user.profileImage != null &&
                                        user.profileImage!.isNotEmpty)
                                    ? NetworkImage(
                                        'http://10.0.2.2:8000${user.profileImage}')
                                    : const AssetImage('assets/shivji.jpg')
                                        as ImageProvider,
                          );
                        }),
                        const SizedBox(height: 10),
                        Text(
                          user.username,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        // const SizedBox(height: 4),
                        // const Text("Flutter Developer",
                        //     style: TextStyle(color: Colors.grey)),
                        // const SizedBox(height: 10),
                        // Row(
                        //   children: [
                        //     const Icon(Icons.phone,
                        //         size: 16, color: Colors.grey),
                        //     const SizedBox(width: 6),
                        //     const Text("9824278061",
                        //         style: TextStyle(color: Colors.grey)),
                        //   ],
                        // ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.email,
                                size: 16, color: Colors.grey),
                            const SizedBox(width: 6),
                            Text(user.email,
                                style: const TextStyle(color: Colors.grey)),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Obx(() => Row(
                              children: [
                                _buildInfoCard(
                                    "${wishlistController.wishlistCount.value}",
                                    "Favourite"),
                                // const SizedBox(width: 30),
                                // _buildInfoCard("12", "Already Visited"),
                              ],
                            )),
                        const SizedBox(height: 30),
                        _buildInfoCardButton(
                          Icons.favorite,
                          "Your Favourite",
                          () => Get.to(() => WishlistScreen()),
                        ),
                        const SizedBox(height: 10),
                        buildTellFriendCard(),
                        const SizedBox(height: 10),
                        _buildOptionItem(
                          Icons.local_offer,
                          "Promotions",
                          onTap: () {
                            Get.to(() => PromotionScreen());
                          },
                        ),
                        const SizedBox(height: 10),
                        _buildOptionItem(Icons.settings_outlined, "Settings",
                            onTap: () {
                          Get.to(() => SettingsScreen());
                        }),
                        const SizedBox(height: 10),
                        _buildOptionItem(Icons.translate, "Translate",
                            onTap: () {
                          Get.to(() => TranslationScreen());
                        }),
                        const SizedBox(height: 20),
                        TextButton.icon(
                          onPressed: () => authController.logout(context),
                          icon: const Icon(Icons.logout, color: Colors.red),
                          label: const Text(
                            "Log out",
                            style: TextStyle(
                                color: Colors.redAccent,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}

Widget _buildInfoCard(String value, String label) {
  return Container(
    height: 80,
    width: 140,
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.8),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
                fontWeight: FontWeight.bold, fontSize: 18, color: Colors.black),
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    ),
  );
}

Widget _buildOptionItem(IconData icon, String title,
    {required VoidCallback onTap}) {
  return Container(
    height: 50,
    width: 250,
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.85),
      borderRadius: BorderRadius.circular(12),
    ),
    child: ListTile(
      leading: Icon(icon, color: Colors.blueAccent),
      title: Text(title, style: const TextStyle(color: Colors.black)),
      onTap: onTap,
    ),
  );
}

Widget _buildInfoCardButton(
    IconData icon, String label, VoidCallback onPressed) {
  return Container(
    height: 50,
    width: 250,
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.9),
      borderRadius: BorderRadius.circular(12),
    ),
    child: ElevatedButton.icon(
      icon: Icon(icon, color: Colors.blue),
      label: Text(label, style: const TextStyle(fontFamily: 'bold')),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      onPressed: onPressed,
    ),
  );
}

Widget buildTellFriendCard() {
  return Container(
    height: 50,
    width: 250,
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.85),
      borderRadius: BorderRadius.circular(12),
    ),
    child: ListTile(
      leading: const Icon(Icons.share, color: Colors.blueAccent),
      title:
          const Text("Tell Your Friend", style: TextStyle(color: Colors.black)),
      onTap: () {
        Share.share(
          'Explore Nepal with this amazing tourism app 🇳🇵!\nDownload now: https://example.com/app',
          subject: 'Discover Nepal’s Hidden Gems!',
        );
      },
    ),
  );
}
