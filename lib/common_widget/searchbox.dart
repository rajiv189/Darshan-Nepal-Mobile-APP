// ignore_for_file: prefer_const_constructors

import 'package:darshannepal/consts/consts.dart';

Widget buildSearchBox() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    child: TextField(
      decoration: InputDecoration(
        hintText: 'Search destinations...',
        prefixIcon: Icon(Icons.search),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        fillColor: Colors.white,
        filled: true,
      ),
      onChanged: (value) {
        // handle search logic
      },
    ),
  );
}
