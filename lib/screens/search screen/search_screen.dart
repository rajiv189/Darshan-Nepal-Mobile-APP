// lib/screens/explore/search_screen.dart
import 'package:darshannepal/consts/colors.dart';
import 'package:darshannepal/screens/explore_screen/place_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// class SearchScreen extends StatefulWidget {
//   final List<Map<String, dynamic>> place;

//   const SearchScreen({super.key, required this.place});

//   @override
//   State<SearchScreen> createState() => _SearchScreenState();
// }

// class _SearchScreenState extends State<SearchScreen> {
//   final TextEditingController searchController = TextEditingController();
//   List<Map<String, dynamic>> filteredPlaces = [];

//   @override
//   void initState() {
//     super.initState();
//     filteredPlaces = widget.place;
//     searchController.addListener(_filterPlaces);
//   }

//   void _filterPlaces() {
//     final query = searchController.text.toLowerCase();
//     setState(() {
//       filteredPlaces = widget.place
//           .where((place) =>
//               place['title'].toLowerCase().startsWith(query)) // starts with
//           .toList();
//     });
//   }

//   @override
//   void dispose() {
//     searchController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: lightGrey,
//       appBar: AppBar(
//         title: TextField(
//           controller: searchController,
//           autofocus: true,
//           decoration: const InputDecoration(
//             hintText: 'Search places...',
//             border: InputBorder.none,
//           ),
//         ),
//       ),
//       body: filteredPlaces.isEmpty
//           ? const Center(child: Text('No matching places found.'))
//           : ListView.builder(
//               itemCount: filteredPlaces.length,
//               itemBuilder: (context, index) {
//                 final place = filteredPlaces[index];
//                 final imageUrl =
//                     (place['images'] != null && place['images'].isNotEmpty)
//                         ? 'http://10.0.2.2:8000${place['images'][0]['image']}'
//                         : 'https://via.placeholder.com/300';

//                 return ListTile(
//                   leading: Image.network(
//                     imageUrl,
//                     width: 60,
//                     height: 60,
//                     fit: BoxFit.cover,
//                   ),
//                   title: Text(place['title'] ?? ''),
//                   subtitle: Text(place['address'] ?? ''),
//                   onTap: () {
//                     Get.toNamed('/placeDetail', arguments: place);
//                   },
//                 );
//               },
//             ),
//     );
//   }
// }

class SearchScreen extends StatefulWidget {
  final List<Map<String, dynamic>> place;

  const SearchScreen({super.key, required this.place});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController searchController = TextEditingController();
  List<Map<String, dynamic>> filteredPlaces = [];

  @override
  void initState() {
    super.initState();
    filteredPlaces = widget.place;
    searchController.addListener(_filterPlaces);
  }

  void _filterPlaces() {
    final query = searchController.text.toLowerCase();
    setState(() {
      filteredPlaces = widget.place
          .where(
              (place) => (place['title'] ?? '').toLowerCase().startsWith(query))
          .toList();
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightGrey,
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D6EFD),
        title: TextField(
          controller: searchController,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Search places...',
            border: InputBorder.none,
          ),
        ),
      ),
      body: filteredPlaces.isEmpty
          ? const Center(child: Text('No matching places found.'))
          : ListView.builder(
              itemCount: filteredPlaces.length,
              itemBuilder: (context, index) {
                final place = filteredPlaces[index];
                final rawImage = (place['images'] != null &&
                        place['images'].isNotEmpty &&
                        place['images'][0]['image'] != null)
                    ? place['images'][0]['image']
                    : null;

                final imageUrl = (rawImage != null &&
                        !rawImage.toString().startsWith('http'))
                    ? 'http://10.0.2.2:8000$rawImage'
                    : (rawImage ?? 'https://via.placeholder.com/300');

                return ListTile(
                  leading: Image.network(
                    imageUrl,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                  title: Text(place['title'] ?? ''),
                  subtitle: Text(place['address'] ?? ''),
                  onTap: () {
                    Get.to(() => PlaceDetailScreen(place: place));
                  },
                );
              },
            ),
    );
  }
}
