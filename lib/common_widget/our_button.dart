// ignore_for_file: non_constant_identifier_names, prefer_const_constructors

import 'package:darshannepal/consts/consts.dart';

Widget OurButton({onpress, color, textcolor, String? title}) {
  return ElevatedButton(
    style: ElevatedButton.styleFrom(
      padding: EdgeInsets.all(12),
      backgroundColor: color,
    ),
    onPressed: onpress,
    child: Text(
      title!,
      style: TextStyle(
        color: textcolor,
        fontFamily: bold,
      ),
    ),
  );
}
