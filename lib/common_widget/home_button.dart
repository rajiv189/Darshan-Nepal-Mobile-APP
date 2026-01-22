// ignore_for_file: non_constant_identifier_names, prefer_const_constructors

import 'package:darshannepal/consts/consts.dart';

Widget HomeButton({width, height, icon, onpress}) {
  return ClipRRect(
    child: Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(10),
        // ignore: prefer_const_literals_to_create_immutables
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Center(
        child: Image.asset(icon, height: 40, width: 50),
      ),
    ),
  );
}
