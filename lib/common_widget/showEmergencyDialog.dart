// ignore_for_file: unused_element, prefer_const_constructors, file_names, unused_local_variable

// import 'package:darshannepal/consts/consts.dart';
// import 'package:darshannepal/controller/home_controller.dart';
// import 'package:get/get.dart';

// void _showEmergencyDialog(BuildContext context) {
//   final controller = Get.find<HomeController>();

//   showDialog(
//     context: context,
//     builder: (ctx) => AlertDialog(
//       title: Text("Emergency Alert"),
//       content: Text(
//           "Are you sure you want to send an emergency message to your contacts?"),
//       actions: [
//         TextButton(
//           child: Text("Cancel"),
//           onPressed: () => Navigator.of(ctx).pop(),
//         ),
//         ElevatedButton(
//           child: Text("Yes, Send"),
//           onPressed: () async {
//             Navigator.of(ctx).pop();
//             await controller.sendEmergencyAlert();
//           },
//         ),
//       ],
//     ),
//   );
// }
