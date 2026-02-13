import 'package:flutter/material.dart';

class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});

  // ✅ Make this static const because it's a compile-time constant
  static const List<Map<String, String>> categories = [
    {'title': 'Hamburger', 'image': 'assets/images/hamburger .png'},
    {'title': 'Pizza', 'image': 'assets/images/piz.png'},
    {'title': 'Noodles', 'image': 'assets/images/nood.png'},
    {'title': 'Meat', 'image': 'assets/images/mea.png'},
    {'title': 'Vegetable', 'image': 'assets/images/veg.png'},
    {'title': 'Dessert', 'image': 'assets/images/des.png'},
    {'title': 'Drink', 'image': 'assets/images/drii.png'},
    {'title': 'Bread', 'image': 'assets/images/brea.png'},
    {'title': 'Croissant', 'image': 'assets/images/drii.png'},
    {'title': 'Pancakes', 'image': 'assets/images/piz.png'},
    {'title': 'Cheese', 'image': 'assets/images/nood.png'},
    {'title': 'French Fries', 'image': 'assets/images/mea.png'},
    {'title': 'Sandwich', 'image': 'assets/images/des.png'},
    {'title': 'Taco', 'image': 'assets/images/drii.png'},
    {'title': 'Pot of Food', 'image': 'assets/images/veg.png'},
    {'title': 'Salad', 'image': 'assets/images/nood.png'},
    {'title': 'Bento', 'image': 'assets/images/des.png'},
    {'title': 'Cooked Rice', 'image': 'assets/images/veg.png'},
    {'title': 'Spaghetti', 'image': 'assets/images/drii.png'},
    {'title': 'Sushi', 'image': 'assets/images/brea.png'},
    {'title': 'Ice Cream', 'image': 'assets/images/piz.png'},
    {'title': 'Cookies', 'image': 'assets/images/mea.png'},
    {'title': 'Beverage', 'image': 'assets/images/des.png'},
    {'title': 'More', 'image': 'assets/images/drii.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('More Category'),
        backgroundColor: const Color(0xFF121212),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: GridView.builder(
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4, // 4 items per row
            mainAxisSpacing: 20,
            crossAxisSpacing: 15,
            childAspectRatio: 0.8,
          ),
          itemBuilder: (context, index) {
            final category = categories[index];
            return Column(
              children: [
                Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(category['image']!),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  category['title']!,
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
