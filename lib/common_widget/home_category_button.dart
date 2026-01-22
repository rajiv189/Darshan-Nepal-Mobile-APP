// ignore_for_file: non_constant_identifier_names

import 'package:darshannepal/consts/consts.dart';

Widget HomeCategoryButton({String? title, String? icon}) {
  return Column(
    children: [
      Container(
        height: 50,
        width: 50,
        decoration: BoxDecoration(
          color: whiteColor,
          shape: BoxShape.circle,
          image: DecorationImage(
            image: AssetImage(icon!),
            fit: BoxFit.cover,
          ),
        ),
      ),
      const SizedBox(height: 4),
      Text(title!),
    ],
  );
}
