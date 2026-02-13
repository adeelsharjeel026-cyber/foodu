// ignore_for_file: unused_element_parameter

import 'package:flutter/material.dart';
import 'package:foodu/BurgerPage.dart';
import 'package:foodu/SearchPage.dart';
import 'package:foodu/SpecialOffersPage.dart';
import 'package:foodu/cartpage.dart';
import 'package:foodu/categorypage.dart';
import 'package:foodu/notificationpage.dart';
import 'package:foodu/pizaapage.dart';
import 'package:foodu/saladdetailpage.dart';

// --- Reusable Widget for Discount Guaranteed Items ---
class _DiscountGuaranteedItem extends StatelessWidget {
  final String title;
  final String rating;
  final String price;
  final String deliveryPrice;
  final String distance;
  final String imageUrl;
  final VoidCallback? onTap;

  const _DiscountGuaranteedItem({
    required this.title,
    required this.rating,
    required this.price,
    required this.deliveryPrice,
    required this.distance,
    required this.imageUrl,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 250,
        margin: const EdgeInsets.only(right: 20.0),
        decoration: BoxDecoration(
          color: Colors.grey[900],
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(15),
                  ),
                  child: Image.asset(
                    imageUrl,
                    height: 100,
                    width: 250,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  bottom: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.bodyLarge,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),

                  Text(
                    '$distance | $rating',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 8),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        price,
                        style: Theme.of(
                          context,
                        ).textTheme.titleSmall?.copyWith(color: Colors.green),
                      ),
                      const SizedBox(width: 8),

                      const Text('|', style: TextStyle(color: Colors.grey)),
                      const SizedBox(width: 8),

                      const Icon(
                        Icons.delivery_dining,
                        color: Colors.green,
                        size: 18,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        deliveryPrice,
                        style: Theme.of(
                          context,
                        ).textTheme.titleSmall?.copyWith(color: Colors.white),
                      ),
                      const Spacer(),

                      const Icon(
                        Icons.favorite,
                        color: Colors.pinkAccent,
                        size: 24,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecommendedFoodItem extends StatelessWidget {
  final String name;
  final String details;
  final String price;
  final String imageUrl;

  const _RecommendedFoodItem({
    required this.name,
    required this.details,
    required this.price,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey[900],
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                imageUrl,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 100,
                  height: 100,
                  color: Colors.blueGrey,
                  alignment: Alignment.center,
                ),
              ),
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    name,
                    style: Theme.of(context).textTheme.titleMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 5),
                  Text(details, style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 5),

                  Row(
                    children: [
                      const Icon(Icons.delivery_dining, size: 24),
                      const SizedBox(width: 5),
                      Text(
                        price,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            IconButton(
              icon: const Icon(Icons.favorite, color: Colors.pink),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String emoji;
  final VoidCallback onSeeAll;

  const _SectionHeader({
    required this.title,
    required this.emoji,
    required this.onSeeAll,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('$title $emoji', style: Theme.of(context).textTheme.titleMedium),
        TextButton(
          onPressed: onSeeAll,
          child: const Text('See All', style: TextStyle(color: Colors.green)),
        ),
      ],
    );
  }
}

class FoodHomePage extends StatelessWidget {
  const FoodHomePage({super.key});

  final List<Map<String, String>> _discountItems = const [
    {
      'title': 'Vegetarian Menu',
      'distance': '1.7 KM',
      'rating': '⭐ 4.7 (903)',
      'price': '\$6.50',
      'deliveryPrice': '\$2.00',
      'imageUrl': 'assets/images/Salad.png',
    },
    {
      'title': 'Mixed Garden Salad',
      'distance': '1.5 KM',
      'rating': '⭐ 4.8 (1.2k)',
      'price': '\$6.00',
      'deliveryPrice': '\$2.00',
      'imageUrl': 'assets/images/Salad.png',
    },
  ];

  final List<Map<String, String>> _recommendedItems = const [
    {
      'name': 'Vegetarian Noodle',
      'details': '2.8 KM | ⭐ 4.9 (2.3k)',
      'price': '\$8.50',
      'imageUrl': 'assets/images/chopstick.png',
    },
    {
      'name': 'Pizza Hut - Lymank',
      'details': '1.2 KM | ⭐ 4.5 (9.1k)',
      'price': '\$9.50',
      'imageUrl': 'assets/images/pizaaa.png',
    },
    {
      'name': 'Mozzarella Cheese Burger',
      'details': '1.0 KM | ⭐ 4.6 (1.9k)',
      'price': '\$7.50',
      'imageUrl': 'assets/images/mozela.png',
    },
    {
      'name': 'Fruit Salad - Kumpa',
      'details': '1.8 KM | ⭐ 4.7 (1.7k)',
      'price': '\$5.00 |',
      'imageUrl': 'assets/images/masala.png',
    },
    {
      'name': 'Pizza Queen - Sonar...',
      'details': '1.7 KM | ⭐ 4.7 (90P)',
      'price': '\$10.00/',
      'imageUrl': 'assets/images/mushroom.png',
    },
  ];

  Widget _buildCategoryItem(String imagePath, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: 17.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            imagePath,
            width: 60,
            height: 70,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              width: 60,
              height: 70,
              color: Colors.grey[800],
              alignment: Alignment.center,
              child: const Icon(Icons.error, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFilterButton(String text, bool isSelected) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: ChoiceChip(
        label: Text(text),
        selected: isSelected,
        selectedColor: Colors.green,
        backgroundColor: Colors.grey[800],
        labelStyle: TextStyle(color: isSelected ? Colors.black : Colors.white),
        onSelected: (selected) {},
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 60,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: CircleAvatar(
            backgroundColor: Colors.grey[800],
            child: const Icon(Icons.person, color: Colors.white), // User Avatar
          ),
        ),

        title: Row(
          children: [
            Text(
              'Deliver to ',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.normal),
            ),
            Text(
              'Times Square',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const Icon(Icons.arrow_drop_down, color: Colors.green),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => NotificationPage()),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.shopping_bag_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartPage()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: 'What are you searching for?',
                hintStyle: const TextStyle(color: Colors.grey),
                filled: true,
                fillColor: Colors.grey[850],
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.filter_list, color: Colors.grey),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SearchPage()),
                    );
                  },
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 15.0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            _SectionHeader(
              title: 'Special Offers',
              emoji: '',
              onSeeAll: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SpecialOffersPage(),
                  ),
                );
              },
            ),
            const SizedBox(height: 10),
            Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.green[700],
                borderRadius: BorderRadius.circular(15),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.network(
                        'https://via.placeholder.com/400x150/4CAF50/FFFFFF?text=30%25+DISCOUNT+BURGER',
                        fit: BoxFit.cover,
                        colorBlendMode: BlendMode.modulate,
                        color: Colors.black.withOpacity(0.1),
                        errorBuilder: (context, error, stackTrace) =>
                            Container(color: Colors.green[700]),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 20,
                    left: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '30%',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontSize: 36, color: Colors.white),
                        ),
                        Text(
                          'discount only\nVALID FOR TODAY!',
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall?.copyWith(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: SizedBox(
                      width: 150,
                      height: 150,
                      child: Image.asset(
                        'assets/images/Burger.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildCategoryItem(
                    'assets/images/burgers.png',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const BurgerPage(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 30),

                  _buildCategoryItem(
                    'assets/images/Pizza.png',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PizzaListPage(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 28),

                  _buildCategoryItem('assets/images/Noodle.png'),
                  const SizedBox(width: 28),
                  _buildCategoryItem('assets/images/meat.png'),
                ],
              ),
            ),
            const SizedBox(height: 20),

            SizedBox(
              height: 100,

              child: ListView(
                scrollDirection: Axis.horizontal,

                children: [
                  _buildCategoryItem('assets/images/Vegeta.png'),

                  const SizedBox(width: 28),

                  _buildCategoryItem('assets/images/Dessert.png'),

                  const SizedBox(width: 28),

                  _buildCategoryItem('assets/images/drink.png'),

                  const SizedBox(width: 28),

                  _buildCategoryItem(
                    'assets/images/More.png',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CategoryPage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // --- Discount Guaranteed Section (Horizontal List) ---
            _SectionHeader(
              title: 'Discount Guaranteed!',
              emoji: '👍',
              onSeeAll: () {},
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 200, // Adjusted height for the discount cards
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _discountItems.length,
                itemBuilder: (context, index) {
                  final item = _discountItems[index];
                  return _DiscountGuaranteedItem(
                    title: item['title']!,
                    rating: item['rating']!,
                    price: item['price']!,
                    deliveryPrice: item['deliveryPrice']!,
                    distance: item['distance']!,
                    imageUrl: item['imageUrl']!,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SaladDetailPage(),
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // --- Recommended For You Section ---
            _SectionHeader(
              title: 'Recommended For You',
              emoji: '🤩',
              onSeeAll: () {},
            ),
            const SizedBox(height: 20),

            // Filter Buttons for Recommended Section
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildFilterButton('🍔 All', true), // Selected
                  _buildFilterButton('🍕 Pizza', false),
                  _buildFilterButton('🍜 Noodles', false),
                  _buildFilterButton('🍣 Sushi', false),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // List of Recommended Items
            ListView.builder(
              shrinkWrap: true,
              physics:
                  const NeverScrollableScrollPhysics(), // Important for nested list views
              itemCount: _recommendedItems.length,
              itemBuilder: (context, index) {
                final item = _recommendedItems[index];
                return _RecommendedFoodItem(
                  name: item['name']!,
                  details: item['details']!,
                  price: item['price']!,
                  imageUrl: item['imageUrl']!,
                );
              },
            ),
          ],
        ),
      ),
      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, // Ensure items are fixed width
        backgroundColor: Colors.black, // Dark background
        selectedItemColor: Colors.green, // Selected icon color
        unselectedItemColor: Colors.grey, // Unselected icon color
        showSelectedLabels: true,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on_outlined),
            label: 'Route',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.message_outlined),
            label: 'Message',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_outline),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
