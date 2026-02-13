import 'package:flutter/material.dart';

// Reusable widget for the list item card
class _PizzaListItem extends StatelessWidget {
  final String title;
  final String distance;
  final String rating;
  final String price;
  final String imageUrl;
  final bool isPromo;

  const _PizzaListItem({
    required this.title,
    required this.distance,
    required this.rating,
    required this.price,
    required this.imageUrl,
    this.isPromo = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey[900], // Darker card background
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // --- Image and Promo Tag ---
            Stack(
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
                      decoration: BoxDecoration(
                        color: Colors.blueGrey,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      alignment: Alignment.center,
                      child: const Icon(Icons.error, color: Colors.white),
                    ),
                  ),
                ),
                if (isPromo)
                  Positioned(
                    top: 8,
                    left: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Promo',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 15),
            // --- Details Column ---
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  // Distance and Rating Row
                  Row(
                    children: [
                      Text(
                        distance,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(width: 4),
                      const Text('|', style: TextStyle(color: Colors.grey)),
                      const SizedBox(width: 4),
                      const Icon(Icons.star, color: Colors.amber, size: 16),
                      Text(
                        rating,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Price and Heart Row
                  Row(
                    children: [
                      const Icon(
                        Icons.delivery_dining, // Scooter/Delivery icon
                        color: Colors.green,
                        size: 20,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        price,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      const Icon(
                        Icons.favorite,
                        color: Colors.pinkAccent, // Heart color
                        size: 28,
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

// Main Page Widget
class PizzaListPage extends StatelessWidget {
  const PizzaListPage({super.key});

  final List<Map<String, dynamic>> pizzaList = const [
    {
      'title': 'Pizza Toss Pizzeria',
      'distance': '1.6 km',
      'rating': '4.6 (1.9k)',
      'price': '\$2.50',
      'isPromo': true,
      'imageUrl': 'assets/images/pizaaa.png',
    },
    {
      'title': 'Slice of Heaven',
      'distance': '1.4 km',
      'rating': '4.7 (1.7k)',
      'price': '\$2.00',
      'isPromo': false,
      'imageUrl': 'assets/images/pizaaa.png',
    },
    {
      'title': 'Golden Globe Pizza',
      'distance': '800 m',
      'rating': '4.9 (2.3k)',
      'price': '\$2.00',
      'isPromo': false,
      'imageUrl': 'assets/images/pizaaa.png',
    },
    {
      'title': 'Tower of Pizza',
      'distance': '1.2 km',
      'rating': '4.5 (1.9k)',
      'price': '\$1.50',
      'isPromo': true,
      'imageUrl': 'assets/images/pizaaa.png',
    },
    {
      'title': 'Slice of Italy Pizza',
      'distance': '1.7 km',
      'rating': '4.7 (900)',
      'price': '\$2.50',
      'isPromo': false,
      'imageUrl': 'assets/images/pizaaa.png',
    },
  ];

  Widget _buildFilterButton(String label, IconData icon, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      child: OutlinedButton.icon(
        onPressed: () {},
        icon: Icon(icon, size: 18),
        label: Text(label),
        style: OutlinedButton.styleFrom(
          foregroundColor: isSelected ? Colors.black : Colors.white,
          backgroundColor: isSelected ? Colors.green : Colors.black,
          side: BorderSide(
            color: isSelected ? Colors.green : Colors.grey[800]!,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context), // Go back
        ),
        title: const Text('Pizza'),
        centerTitle: false,
      ),
      body: Column(
        children: [
          // --- Filter/Sort Buttons ---
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 10.0,
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterButton(
                    'Filter',
                    Icons.filter_list,
                    true,
                  ), // Selected (green background)
                  _buildFilterButton('Sort', Icons.sort, false),
                  _buildFilterButton(
                    'Promo',
                    Icons.local_offer_outlined,
                    false,
                  ),
                  _buildFilterButton(
                    'Self Pick',
                    Icons.shopping_bag_outlined,
                    false,
                  ),
                ],
              ),
            ),
          ),
          const Divider(color: Colors.grey, height: 1),
          // --- Pizza List ---
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: pizzaList.length,
              itemBuilder: (context, index) {
                final pizza = pizzaList[index];
                return _PizzaListItem(
                  title: pizza['title'],
                  distance: pizza['distance'],
                  rating: pizza['rating'],
                  price: pizza['price'],
                  imageUrl: pizza['imageUrl'],
                  isPromo: pizza['isPromo'],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
