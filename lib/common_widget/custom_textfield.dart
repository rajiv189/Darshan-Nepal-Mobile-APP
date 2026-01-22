// ignore_for_file: non_constant_identifier_names, prefer_const_constructors

import 'package:darshannepal/consts/consts.dart';

// Widget CustomTextField({String? title, String? hint, controller, suffixIcon}) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text(
//         title!,
//         style:
//             TextStyle(color: Colors.white, fontFamily: semibold, fontSize: 16),
//       ),
//       SizedBox(
//         height: 5,
//       ),
//       TextFormField(
//         controller: controller,
//         decoration: InputDecoration(
//           hintStyle: TextStyle(
//             fontFamily: semibold,
//             color: textfieldGrey,
//           ),
//           hintText: hint,
//           suffixIcon: suffixIcon,
//           isDense: true,
//           fillColor: lightGrey,
//           filled: true,
//           border: InputBorder.none,
//           focusedBorder: OutlineInputBorder(
//             borderSide: BorderSide(
//               color: redColor,
//             ),
//           ),
//         ),
//       ),
//       SizedBox(
//         height: 5,
//       ),
//     ],
//   );
// }

Widget CustomTextField({
  String? title,
  String? hint,
  TextEditingController? controller,
  Widget? suffixIcon,
  bool obscureText = false,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title!,
        style: const TextStyle(
          color: Colors.white,
          fontFamily: semibold,
          fontSize: 16,
        ),
      ),
      const SizedBox(height: 5),
      TextFormField(
        controller: controller,
        obscureText: obscureText,
        decoration: InputDecoration(
          hintStyle: const TextStyle(
            fontFamily: semibold,
            color: textfieldGrey,
          ),
          hintText: hint,
          suffixIcon: suffixIcon,
          isDense: true,
          fillColor: lightGrey,
          filled: true,
          border: InputBorder.none,
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(
              color: redColor,
            ),
          ),
        ),
      ),
      const SizedBox(height: 5),
    ],
  );
}
