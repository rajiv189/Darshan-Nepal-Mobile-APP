// ignore_for_file: use_key_in_widget_constructors, unused_import

import 'package:darshannepal/consts/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PromotionScreen extends StatelessWidget {
  final List<Map<String, String>> promotions = [
    {
      'title': 'Luxury Escape - 40% Off',
      'description':
          'Book your stay at Hotel Annapurna, Kathmandu and enjoy 40% off on deluxe rooms for this weekend only.',
      'image':
          'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?auto=format&fit=crop&w=800&q=80',
    },
    {
      'title': 'Pokhara Lakeside Deal',
      'description':
          'Stay 3 nights at Lakeside Retreat Hotel and pay for only 2! Offer valid till July 15.',
      'image':
          'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?auto=format&fit=crop&w=800&q=80',
    },
    {
      'title': 'Chitwan Jungle Resort Offer',
      'description':
          'Get 25% discount on family rooms with free jungle safari tickets included.',
      'image':
          'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?auto=format&fit=crop&w=800&q=80',
    },
    {
      'title': 'Honeymoon Special',
      'description':
          'Book a honeymoon suite at Himalayan View Resort and receive a complimentary candlelight dinner.',
      'image':
          'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?auto=format&fit=crop&w=800&q=80',
    },
    {
      'title': 'Budget Stay in Thamel',
      'description':
          'Looking for budget options? Stay at Thamel Comfort Inn and save 15% on early bookings.',
      'image':
          'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?auto=format&fit=crop&w=800&q=80',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightGrey,
      appBar: AppBar(
        title: const Text("Promotions"),
        backgroundColor: const Color(0xFF0D6EFD),
      ),
      body: ListView.builder(
        itemCount: promotions.length,
        itemBuilder: (context, index) {
          final promo = promotions[index];
          return Card(
            margin: const EdgeInsets.all(10),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(
                  promo['image'] ?? '',
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Text(
                    promo['title'] ?? '',
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  child: Text(
                    promo['description'] ?? '',
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          );
        },
      ),
    );
  }
}
