import 'package:flutter/material.dart';
import 'package:foodu/desertpage.dart';

class SearchNotFoundPage extends StatelessWidget {
  const SearchNotFoundPage({super.key});

  Widget _buildFilterButton(String label) {
    const Color primaryGreen = Color(0xFF1DB954);
    const Color darkBackground = Color(0xFF0E0E0E);

    IconData? iconData;
    if (label == 'Filter') {
      iconData = Icons.filter_list;
    } else if (label == 'Sort') {
      iconData = Icons.import_export;
    }

    if (iconData != null) {
      return Padding(
        padding: const EdgeInsets.only(right: 8.0),
        child: OutlinedButton.icon(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            backgroundColor: darkBackground,
            side: const BorderSide(color: primaryGreen, width: 1.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30.0),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          ),
          icon: Icon(iconData, color: primaryGreen, size: 20),
          label: Text(
            label,
            style: const TextStyle(
              color: primaryGreen,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: darkBackground,
          side: const BorderSide(color: primaryGreen, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.0),
          ),
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 18),
        ),
        onPressed: () {},
        child: Text(
          label,
          style: const TextStyle(color: primaryGreen, fontSize: 14),
        ),
      ),
    );
  }

  Widget _buildSearchBarWithArrow(BuildContext context) {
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
                  builder: (context) => const DessertResultsPage(),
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
              ),

              child: const Row(
                children: [
                  Icon(Icons.search, color: Colors.grey, size: 24),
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

  @override
  Widget build(BuildContext context) {
    const Color darkBackground = Color(0xFF0E0E0E);

    return Scaffold(
      backgroundColor: darkBackground,
      appBar: AppBar(
        backgroundColor: darkBackground,
        elevation: 0,
        automaticallyImplyLeading: false,
        toolbarHeight: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 20.0, left: 8.0),
            child: _buildSearchBarWithArrow(context),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterButton('Filter'),
                  _buildFilterButton('Sort'),
                  _buildFilterButton('Promo'),
                  _buildFilterButton('Self Pick'),
                ],
              ),
            ),
          ),

          const SizedBox(height: 40),

          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/wome.png',
                    width: 335,
                    height: 247,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: 150,
                      height: 150,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.grey[800],
                      ),
                      child: const Icon(
                        Icons.sentiment_dissatisfied,
                        color: Colors.white,
                        size: 70,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Not Found',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Sorry, the keyword you entered cannot be found,\nplease check again or search with another keyword.',
                    style: TextStyle(color: Colors.grey),
                    textAlign: TextAlign.center,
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
