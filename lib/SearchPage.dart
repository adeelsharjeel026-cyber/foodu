import 'package:flutter/material.dart';
// Note: Assuming SearchNotFoundPage is correctly imported and exists
import 'package:foodu/SearchNotFoundPage.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  Widget _buildSearchBarWithArrow(BuildContext context) {
    const Color primaryGreen = Color(0xFF1DB954);
    const Color searchFieldFill = Color(0xFF232323);

    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        const SizedBox(width: 8),

        Expanded(
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SearchNotFoundPage(),
                ),
              );
            },
            child: Container(
              height: 50,
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: searchFieldFill,
                borderRadius: BorderRadius.circular(10.0),
                border: Border.all(color: primaryGreen, width: 1.5),
              ),

              child: const Row(
                children: [
                  Icon(Icons.search, color: Colors.green, size: 24),
                  SizedBox(width: 12),
                  Text(
                    'What are you craving?',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOutlineButton(String text) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: Colors.green),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      ),
      onPressed: () {},
      child: Text(text, style: const TextStyle(color: Colors.green)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final recentSearches = [
      'Italian Pizza',
      'Burger King',
      'Salad',
      'Vegetarian',
      'Desert',
      'Pancakes',
    ];

    final popularCuisines = [
      'Breakfast',
      'Fast Food',
      'Snack',
      'Beverages',
      'Chicken',
      'Noodles',
      'Rice',
      'Seafood',
      'International',
    ];

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        automaticallyImplyLeading: false,
        toolbarHeight: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 8.0, bottom: 20.0, left: 8.0),
              child: _buildSearchBarWithArrow(context),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Recent Searches',
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium?.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: recentSearches
                        .map((text) => _buildOutlineButton(text))
                        .toList(),
                  ),
                  const SizedBox(height: 25),

                  Text(
                    'Popular Cuisines',
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium?.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: popularCuisines
                        .map((text) => _buildOutlineButton(text))
                        .toList(),
                  ),
                  const SizedBox(height: 25),

                  Text(
                    'All Cuisines',
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium?.copyWith(color: Colors.white),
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
