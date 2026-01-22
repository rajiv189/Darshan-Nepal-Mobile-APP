// ignore_for_file: unused_element, unnecessary_import, prefer_const_constructors, unused_import

import 'package:darshannepal/consts/consts.dart';
import 'package:darshannepal/consts/lists.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

// Widget buildFeaturedList(List<dynamic> places) {
//   return SizedBox(
//     height: 230,
//     child: ListView.builder(
//       scrollDirection: Axis.horizontal,
//       itemCount: places.length,
//       itemBuilder: (context, index) {
//         final place = places[index];
//         return GestureDetector(
//           onTap: () {
//             // Navigate or show details with Get.to(), or open snackbar
//             Get.snackbar('Clicked', place['title']);
//           },
//           child: Container(
//             width: 160,
//             margin: const EdgeInsets.only(left: 16, right: 8),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(12),
//               image: DecorationImage(
//                 image: NetworkImage(place['image']),
//                 fit: BoxFit.cover,
//               ),
//             ),
//             child: Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(12),
//                 gradient: LinearGradient(
//                   colors: [Colors.black.withOpacity(0.6), Colors.transparent],
//                   begin: Alignment.bottomCenter,
//                   end: Alignment.topCenter,
//                 ),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(12.0),
//                 child: Align(
//                   alignment: Alignment.bottomLeft,
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         place['title'],
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       Text(
//                         place['address'] ?? '-',
//                         style: const TextStyle(
//                           color: Colors.white70,
//                           fontSize: 12,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     ),
//   );
// }
Widget buildFeaturedList(RxList<dynamic> placeList) {
  if (placeList.isEmpty) {
    return const Padding(
      padding: EdgeInsets.all(16.0),
      child: Text("No places available."),
    );
  }

  return SizedBox(
    height: 200,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: placeList.length,
      itemBuilder: (context, index) {
        final place = placeList[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 8),
          child: Container(
            width: 160,
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Image.network(
                    'http://10.0.2.2:8000${place['image']}',
                    fit: BoxFit.cover,
                    width: double.infinity,
                    errorBuilder: (context, error, stackTrace) =>
                        Icon(Icons.broken_image),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  place['title'] ?? '',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  place['city']['name'] ?? '',
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}
