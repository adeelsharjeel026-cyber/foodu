import 'package:flutter/material.dart';
import 'package:foodu/filterpage.dart';

class DessertResultsPage extends StatelessWidget {
  const DessertResultsPage({super.key});

  // Dummy data for the food listing
  final List<Map<String, dynamic>> foodItems = const [
    {
      'isPromo': true,
      'restaurant': 'Cupcakin\' Around!',
      'distance': '1.4 km',
      'rating': 4.8,
      'reviews': 2.8,
      'deliveryFee': 1.50,
      'imageAsset': 'assets/images/dese.png',
      'isRestaurant': true,
    },
    {
      'isPromo': false,
      'name': 'Special Dessert with Straw..',
      'price': 8.50,
      'imageAsset': 'assets/images/ice.png',
      'isRestaurant': false,
    },
    {
      'isPromo': false,
      'name': 'Special Dessert with Straw..',
      'price': 8.50,
      'imageAsset': 'assets/images/ice.png',
      'isRestaurant': false,
    },
    {
      'isPromo': true,
      'restaurant': 'Cupcake Wizard',
      'distance': '1.7 km',
      'rating': 4.7,
      'reviews': 2.5,
      'deliveryFee': 2.00,
      'imageAsset': 'assets/images/dese.png',
      'isRestaurant': true,
    },
    {
      'isPromo': false,
      'name': 'Special Dessert with Straw..',
      'price': 8.50,
      'imageAsset': 'assets/images/ice.png',
      'isRestaurant': false,
    },
    {
      'isPromo': false,
      'name': 'Special Dessert with Straw..',
      'price': 8.50,
      'imageAsset': 'assets/images/ice.png',
      'isRestaurant': false,
    },
  ];

  final Color darkBackground = const Color(0xFF1C1C1C);
  final Color primaryGreen = const Color(0xFF1DB954);
  final Color searchFieldFill = const Color(0xFF232323);

  // --- Helper Widget for Filter Buttons ---
  Widget _buildFilterButton(String label, IconData? iconData) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: OutlinedButton.icon(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          backgroundColor: darkBackground,
          side: BorderSide(color: primaryGreen, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.0),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
        icon: iconData != null
            ? Icon(iconData, color: primaryGreen, size: 20)
            : const SizedBox.shrink(),
        label: Text(
          label,
          style: TextStyle(
            color: primaryGreen,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  // --- Custom Search Bar ---
  Widget _buildCustomSearchBar(BuildContext context) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: searchFieldFill,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: TextField(
        controller: TextEditingController(text: 'Dessert'),
        style: const TextStyle(color: Colors.white, fontSize: 16),
        decoration: InputDecoration(
          prefixIcon: const Icon(Icons.search, color: Colors.white70, size: 24),
          contentPadding: const EdgeInsets.symmetric(
            vertical: 10.0,
            horizontal: 0,
          ),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
        ),
        cursorColor: primaryGreen,
      ),
    );
  }

  // --- Food Item Card ---
  Widget _buildFoodItemCard(Map<String, dynamic> item) {
    if (item['isRestaurant'] == true) {
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Container(
                        width: 150,
                        height: 100,
                        color: Colors.grey[800],
                        child: Center(
                          child: item['imageAsset'].endsWith('.png')
                              ? Image.asset(
                                  item['imageAsset'],
                                  width: item['isPromo'] ? 150 : null,
                                  height: item['isPromo'] ? 100 : null,
                                  fit: item['isPromo']
                                      ? BoxFit.cover
                                      : BoxFit.contain,
                                  errorBuilder: (c, e, s) => const Icon(
                                    Icons.cake,
                                    color: Colors.white,
                                  ),
                                )
                              : const Icon(
                                  Icons.cake,
                                  color: Colors.white,
                                  size: 50,
                                ),
                        ),
                      ),
                    ),
                    if (item['isPromo'])
                      Positioned(
                        top: 8,
                        left: 20,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: primaryGreen,
                            borderRadius: const BorderRadius.horizontal(
                              right: Radius.circular(5.0),
                            ),
                          ),
                          child: const Text(
                            'Promo',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['restaurant'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Text(
                              '${item['distance']} | ',
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                            const Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 14,
                            ),
                            Text(
                              ' ${item['rating']} (${item['reviews']}k)',
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.electric_scooter,
                                  color: Colors.grey,
                                  size: 16,
                                ),
                                Text(
                                  ' \$${item['deliveryFee'].toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Icon(
                                Icons.favorite,
                                color: Colors.pink[300],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // 👈 Added Divider here, only for restaurants
          const Divider(color: Colors.white24, thickness: 1, height: 0),
          const SizedBox(height: 16), // Space after the line
        ],
      );
    } else {
      // --- Non-restaurant dessert item ---
      return Padding(
        padding: const EdgeInsets.only(bottom: 16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Container(
                width: 100,
                height: 100,
                color: Colors.grey[800],
                child: Center(
                  child: item['imageAsset'].endsWith('.png')
                      ? Image.asset(
                          item['imageAsset'],
                          fit: BoxFit.contain,
                          errorBuilder: (c, e, s) =>
                              const Icon(Icons.cake, color: Colors.white),
                        )
                      : const Icon(Icons.cake, color: Colors.white, size: 30),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 12.0, top: 12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['name'],
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '\$${item['price'].toStringAsFixed(2)}',
                      style: TextStyle(
                        color: primaryGreen,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBackground,
      appBar: AppBar(
        backgroundColor: darkBackground,
        elevation: 0,
        toolbarHeight: 60,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            const SizedBox(width: 8),
            Expanded(child: _buildCustomSearchBar(context)),
          ],
        ),
        titleSpacing: 0,
        centerTitle: false,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 8.0,
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  // --- Filter Button with Navigator.pushReplacement ---
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const FilterPage(),
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        backgroundColor: const Color(0xFF1C1C1C),
                        side: const BorderSide(
                          color: Color(0xFF1DB954),
                          width: 1.5,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                      ),
                      icon: const Icon(
                        Icons.filter_list,
                        color: Color(0xFF1DB954),
                        size: 20,
                      ),
                      label: const Text(
                        'Filter',
                        style: TextStyle(
                          color: Color(0xFF1DB954),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),

                  // --- Rest of Buttons Remain the Same ---
                  _buildFilterButton('Sort', Icons.sort),
                  _buildFilterButton('Promo', null),
                  _buildFilterButton('Self Pick', null),
                ],
              ),
            ),
          ),

          const Divider(color: Colors.white10, thickness: 1, height: 16),
          Expanded(
            child: ListView.builder(
              // Removed horizontal padding from ListView
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: foodItems.length,
              itemBuilder: (context, index) {
                return _buildFoodItemCard(foodItems[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
