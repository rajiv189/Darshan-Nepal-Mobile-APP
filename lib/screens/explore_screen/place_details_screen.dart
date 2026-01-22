// ignore_for_file: prefer_const_constructors, unnecessary_import

import 'package:darshannepal/common_widget/our_button.dart';
import 'package:darshannepal/consts/consts.dart';
import 'package:darshannepal/screens/map_screen/map_screen.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:get/get.dart';

// class PlaceDetailScreen extends StatelessWidget {
//   final Map<String, dynamic> place;

//   const PlaceDetailScreen({super.key, required this.place});

//   @override
//   Widget build(BuildContext context) {
//     final imageList = [place['image']]; // prepare for future multiple images

//     return Scaffold(
//       backgroundColor: lightGrey,
//       appBar: AppBar(
//         title: Text(place['title']),
//         backgroundColor: Colors.blue,
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Image slider
//             CarouselSlider(
//               options: CarouselOptions(
//                 height: 250,
//                 autoPlay: true,
//                 enlargeCenterPage: true,
//               ),
//               items: imageList.map((imgUrl) {
//                 return Builder(
//                   builder: (BuildContext context) {
//                     return Container(
//                       width: MediaQuery.of(context).size.width,
//                       margin: const EdgeInsets.symmetric(horizontal: 5),
//                       decoration: BoxDecoration(
//                         color: Colors.grey[300],
//                       ),
//                       child: Image.network(imgUrl, fit: BoxFit.cover),
//                     );
//                   },
//                 );
//               }).toList(),
//             ),

//             // Info section
//             Padding(
//               padding: const EdgeInsets.all(12.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(place['title'],
//                       style:
//                           TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
//                   SizedBox(height: 5),
//                   Text("Category: ${place['category']}",
//                       style: TextStyle(color: Colors.grey[700])),
//                   Text("City: ${place['city']}",
//                       style: TextStyle(color: Colors.grey[700])),
//                   SizedBox(height: 10),
//                   Text(place['description'] ?? '',
//                       style: TextStyle(fontSize: 16)),
//                   Divider(height: 30),
//                   infoRow("Address", place['address']),
//                   //infoRow("Tags", place['tags']),
//                   infoRow("History", place['history']),
//                   infoRow(
//                       "Religious Importance", place['religious_importance']),
//                   infoRow("Festival Time", place['festival_time']),
//                   infoRow("Visiting Hour", place['visiting_hour']),
//                   infoRow("Entry Fee", place['entry_fee']),
//                   infoRow("Dress Code", place['dress_code']),
//                   infoRow("Nearby Attraction", place['nearby_attraction']),
//                   infoRow("User Review", place['user_review']),
//                   infoRow("Accessibility", place['accessibility']),
//                   infoRow("Accommodation", place['accommodation']),
//                   infoRow("Rating", place['rating'].toString()),

//                   OurButton(
//                       title: "For location Visit Map",
//                       textcolor: whiteColor,
//                       color: Colors.blue,
//                       onpress: () {
//                         Get.to(() => MapScreen());
//                       })
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget infoRow(String title, String? value) {
//     if (value == null || value.isEmpty) return SizedBox();
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("$title:", style: TextStyle(fontWeight: FontWeight.bold)),
//           SizedBox(height: 5),
//           Text(value, style: TextStyle(fontSize: 15)),
//         ],
//       ),
//     );
//   }
// }

class PlaceDetailScreen extends StatelessWidget {
  final Map<String, dynamic> place;

  const PlaceDetailScreen({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    // Get list of all image URLs
    final List<String> imageList = (place['images'] as List<dynamic>?)
            ?.map((img) => img['image'].toString())
            .where((url) => url.isNotEmpty)
            .toList() ??
        [];

    return Scaffold(
      backgroundColor: lightGrey,
      appBar: AppBar(
        title: Text(place['title']),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ Image slider (showing all images)
            if (imageList.isNotEmpty)
              CarouselSlider(
                options: CarouselOptions(
                  height: 250,
                  autoPlay: true,
                  enlargeCenterPage: true,
                ),
                items: imageList.map((imgUrl) {
                  return Builder(
                    builder: (BuildContext context) {
                      return Container(
                        width: MediaQuery.of(context).size.width,
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                        ),
                        child: Image.network(imgUrl, fit: BoxFit.cover),
                      );
                    },
                  );
                }).toList(),
              )
            else
              Container(
                height: 250,
                width: double.infinity,
                color: Colors.grey[300],
                child: const Center(
                  child: Icon(Icons.image_not_supported),
                ),
              ),

            // Info section
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(place['title'],
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  Text("Category: ${place['category']}",
                      style: TextStyle(color: Colors.grey[700])),
                  Text("City: ${place['city']}",
                      style: TextStyle(color: Colors.grey[700])),
                  const SizedBox(height: 10),
                  Text(place['description'] ?? '',
                      style: const TextStyle(fontSize: 16)),
                  const Divider(height: 30),
                  infoRow("Address", place['address']),
                  infoRow("History", place['history']),
                  infoRow(
                      "Religious Importance", place['religious_importance']),
                  infoRow("Festival Time", place['festival_time']),
                  infoRow("Visiting Hour", place['visiting_hour']),
                  infoRow("Entry Fee", place['entry_fee']),
                  infoRow("Dress Code", place['dress_code']),
                  infoRow("Nearby Attraction", place['nearby_attraction']),
                  infoRow("User Review", place['user_review']),
                  infoRow("Accessibility", place['accessibility']),
                  infoRow("Accommodation", place['accommodation']),
                  infoRow("Rating", place['rating'].toString()),
                  const SizedBox(height: 20),
                  OurButton(
                    title: "For location Visit Map",
                    textcolor: whiteColor,
                    color: Colors.blue,
                    onpress: () {
                      Get.to(() => MapScreen());
                    },
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget infoRow(String title, String? value) {
    if (value == null || value.isEmpty) return const SizedBox();
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("$title:", style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          Text(value, style: const TextStyle(fontSize: 15)),
        ],
      ),
    );
  }
}
