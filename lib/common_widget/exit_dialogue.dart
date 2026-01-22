// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_import

import 'package:darshannepal/common_widget/our_button.dart';
import 'package:darshannepal/consts/consts.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

Future<bool> exitDialogue(BuildContext context) {
  return showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => Dialog(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: lightGrey,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Confirm', style: TextStyle(fontFamily: bold)),
            const Divider(),
            const SizedBox(height: 10),
            Text('Are you sure you want to exit?',
                style: TextStyle(fontSize: 16)),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                OurButton(
                  color: redColor,
                  onpress: () {
                    Navigator.of(context).pop(true); // Exit
                  },
                  textcolor: whiteColor,
                  title: 'Yes',
                ),
                OurButton(
                  color: redColor,
                  onpress: () {
                    Navigator.of(context).pop(false); // Cancel
                  },
                  textcolor: whiteColor,
                  title: "No",
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  ).then((value) => value ?? false); // Fallback to false if dialog is dismissed
}
