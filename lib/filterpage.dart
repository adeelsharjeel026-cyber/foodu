import 'package:flutter/material.dart';
import 'package:foodu/desertpage.dart';

class FilterPage extends StatefulWidget {
  const FilterPage({super.key});

  @override
  State<FilterPage> createState() => _FilterPageState();
}

class _FilterPageState extends State<FilterPage> {
  final Color darkBackground = const Color(0xFF0E0E0E);
  final Color cardColor = const Color(0xFF121212);
  final Color primaryGreen = const Color(0xFF1DB954);

  String selectedSort = 'Recommended';
  String selectedRestaurant = 'Promo';
  String selectedMode = 'Delivery';
  String selectedDeliveryFee = 'Any';
  int activeTab = 0;

  final List<String> cuisines = [
    'Dessert',
    'Beverages',
    'Greek',
    'Chicken',
    'Burgers',
    'Bakery & Cake',
    'Breakfast',
    'Chinese',
    'Pizza',
    'Fast Food',
    'Seafood',
    'Noodles',
    'French',
    'Hamburger',
    'Lunch',
    'Rice & Pasta',
  ];

  final Set<String> selectedCuisines = {};

  Widget _buildTabItem(String title, int index) {
    final bool isActive = activeTab == index;
    return GestureDetector(
      onTap: () => setState(() => activeTab = index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Text(
              title,
              style: TextStyle(
                color: isActive ? primaryGreen : Colors.white70,
                fontSize: 14,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Container(
            height: 3,
            width: 40,
            decoration: BoxDecoration(
              color: isActive ? primaryGreen : Colors.transparent,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 6.0, left: 4.0),
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Container(
          height: 1,
          color: Colors.grey[800],
          margin: const EdgeInsets.only(bottom: 10),
        ),
      ],
    );
  }

  Widget _buildOptionCard({
    required List<String> options,
    required String selectedOption,
    required Function(String) onSelect,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: options.map((option) {
        final isSelected = option == selectedOption;
        return InkWell(
          onTap: () => onSelect(option),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6.0),
            child: Row(
              children: [
                Icon(
                  isSelected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_off,
                  color: isSelected ? primaryGreen : Colors.grey,
                  size: 20,
                ),
                const SizedBox(width: 10),
                Text(
                  option,
                  style: TextStyle(
                    color: isSelected ? primaryGreen : Colors.white70,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCuisineList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: cuisines.map((cuisine) {
        final isSelected = selectedCuisines.contains(cuisine);
        return CheckboxListTile(
          value: isSelected,
          onChanged: (val) {
            setState(() {
              if (val == true) {
                selectedCuisines.add(cuisine);
              } else {
                selectedCuisines.remove(cuisine);
              }
            });
          },
          title: Text(
            cuisine,
            style: const TextStyle(color: Colors.white, fontSize: 15),
          ),
          controlAffinity: ListTileControlAffinity.leading,
          activeColor: primaryGreen,
          checkColor: Colors.white,
          side: const BorderSide(color: Colors.white24),
          contentPadding: EdgeInsets.zero,
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBackground,
      appBar: AppBar(
        backgroundColor: darkBackground,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            // 👇 Go to DessertResultsPage when back arrow pressed
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const DessertResultsPage(),
              ),
            );
          },
        ),
        title: const Text(
          'Filter',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Container(
            color: const Color(0xFF121212),
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildTabItem('Sort by', 0),
                _buildTabItem('Restaurant', 1),
                _buildTabItem('Delivery Fee', 2),
                _buildTabItem('Mode', 3),
              ],
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
        child: ListView(
          children: [
            Container(
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(12.0),
              ),
              padding: const EdgeInsets.all(12.0),
              margin: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('Sort by'),
                  _buildOptionCard(
                    options: [
                      'Recommended',
                      'Popularity',
                      'Rating',
                      'Distance',
                    ],
                    selectedOption: selectedSort,
                    onSelect: (val) => setState(() => selectedSort = val),
                  ),
                ],
              ),
            ),

            Container(
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(12.0),
              ),
              padding: const EdgeInsets.all(12.0),
              margin: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('Restaurant'),
                  _buildOptionCard(
                    options: [
                      'Promo',
                      'Nearby Restaurant',
                      'Small Meals Restaurant',
                    ],
                    selectedOption: selectedRestaurant,
                    onSelect: (val) => setState(() => selectedRestaurant = val),
                  ),
                ],
              ),
            ),

            Container(
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(12.0),
              ),
              padding: const EdgeInsets.all(12.0),
              margin: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('Delivery Fee'),
                  _buildOptionCard(
                    options: ['Any', 'Free', 'Below \$2', 'Below \$5'],
                    selectedOption: selectedDeliveryFee,
                    onSelect: (val) =>
                        setState(() => selectedDeliveryFee = val),
                  ),
                ],
              ),
            ),

            Container(
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(12.0),
              ),
              padding: const EdgeInsets.all(12.0),
              margin: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('Mode'),
                  _buildOptionCard(
                    options: ['Delivery', 'Self Pick-up'],
                    selectedOption: selectedMode,
                    onSelect: (val) => setState(() => selectedMode = val),
                  ),
                ],
              ),
            ),

            Container(
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(12.0),
              ),
              padding: const EdgeInsets.all(12.0),
              margin: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [_buildSectionTitle('Cuisines'), _buildCuisineList()],
              ),
            ),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      // 👇 Skip → DessertResultsPage
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DessertResultsPage(),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.white30),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text(
                      'Skip',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // 👇 Continue → DessertResultsPage
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DessertResultsPage(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryGreen,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                    child: const Text(
                      'Continue',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
