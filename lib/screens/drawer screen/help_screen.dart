import 'package:darshannepal/consts/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HelpScreen extends StatelessWidget {
  HelpScreen({super.key});

  final List<Map<String, String>> faqs = [
    {
      "question": "How can I add a place to favorites?",
      "answer":
          "Click on the heart icon on any place card to add it to your wishlist."
    },
    {
      "question": "Why is the image not loading?",
      "answer":
          "Please check your internet connection and ensure the image URL is valid."
    },
    {
      "question": "How do I change the app language?",
      "answer": "Open the drawer and select your preferred language."
    },
  ];

  final TextEditingController problemController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightGrey,
      appBar: AppBar(
        title: const Text('Help & FAQ'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text(
              'Frequently Asked Questions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ...faqs.map((faq) => ExpansionTile(
                  title: Text(faq['question']!),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(faq['answer']!),
                    )
                  ],
                )),
            const Divider(height: 30),
            const Text(
              'Post Your Problem',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: problemController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: "Describe your issue here...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: () {
                final problem = problemController.text.trim();
                if (problem.isNotEmpty) {
                  Get.snackbar('Submitted', 'Your problem has been sent.',
                      backgroundColor: Colors.green, colorText: Colors.white);
                  problemController.clear();
                } else {
                  Get.snackbar('Error', 'Please write your problem first.',
                      backgroundColor: Colors.red, colorText: Colors.white);
                }
              },
              icon: const Icon(
                Icons.send,
                color: whiteColor,
              ),
              label: const Text(
                "Submit",
                style: TextStyle(color: whiteColor),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
              ),
            )
          ],
        ),
      ),
    );
  }
}
