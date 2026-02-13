import 'package:flutter/material.dart';
import 'package:foodu/FoodHomePage.dart';

class SpecialOffersPage extends StatelessWidget {
  const SpecialOffersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> offers = [
      {
        'discount': '30%',
        'text': 'Discount only\nVALID FoR TODAY!',
        'color': const Color(0xFF00C853),
        'image': 'assets/images/Burger.png',
      },
      {
        'discount': '15%',
        'text': 'Discount only\nVALID FoR TODAY!',
        'color': const Color(0xFFFF9100),
        'image': 'assets/images/egg.png',
      },
      {
        'discount': '20%',
        'text': 'Discount only\nVALID FoR TODAY!',
        'color': const Color(0xFFFF5252),
        'image': 'assets/images/piiiiz.png',
      },
      {
        'discount': '25%',
        'text': 'Discount only\nVALID FoR TODAY!',
        'color': const Color(0xFF2979FF),
        'image': 'assets/images/ollive.png',
      },
      {
        'discount': '30%',
        'text': 'Discount only\nVALID FoR TODAY!',
        'color': const Color(0xFF00C853),
        'image': 'assets/images/Burger.png',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF0E0E0E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0E0E0E),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const FoodHomePage()),
            );
          },
        ),
        title: const Text(
          'Special Offers',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: offers.length,
        itemBuilder: (context, index) {
          final offer = offers[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: offer['color'],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Left side text
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        offer['discount'],
                        style: const TextStyle(
                          fontSize: 32,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        offer['text'],
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 15,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      offer['image'],
                      height: 120,
                      width: 120,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
