import 'package:flutter/material.dart';
import 'package:foodu/PaymentPage.dart';

const Color primaryColor = Color(0xFF38C172);
const Color backgroundColor = Color(0xFF1B2723);

// Define the asset path for the image
const String kFoodImagePath = 'assets/images/Undraw.png';

class OrderPage extends StatelessWidget {
  const OrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Column(
        children: <Widget>[
          // Top Half: Image Area
          Container(
            height: screenHeight * 0.55,
            alignment: Alignment.center,
            child: Image.asset(
              kFoodImagePath,
              width: 300,
              height: 300,
              fit: BoxFit.contain,
            ),
          ),

          // Bottom Half: Text and Button Area
          Container(
            height: screenHeight * 0.45,
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              children: <Widget>[
                const SizedBox(height: 20),

                const Text(
                  'Order for Food',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: primaryColor,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),

                const Text(
                  'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 30),

                // Page indicators
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    _buildSelectedDot(primaryColor),
                    const SizedBox(width: 7),
                    _buildDot(Colors.grey[700]!),
                    const SizedBox(width: 7),
                    _buildDot(Colors.grey[700]!),
                  ],
                ),
                const SizedBox(height: 20),

                // Next button
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PaymentPage(), // 👈 Navigate
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(35),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Next',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Circle dot (inactive)
  static Widget _buildDot(Color color) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  // Rectangle (active)
  static Widget _buildSelectedDot(Color color) {
    return Container(
      width: 30,
      height: 8,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Food Onboarding',
      home: const OrderPage(),
    );
  }
}
