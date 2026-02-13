import 'package:flutter/material.dart';

import 'package:foodu/SplashScreen.dart'; // Required for Timer

void main() {
  runApp(const FooduApp());
}

class FooduApp extends StatelessWidget {
  const FooduApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Foodu Delivery',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Set the primary colors to match the screenshot's dark theme and green accent
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4CAF50), // A bright green
          brightness: Brightness.dark, // Dark theme
          background: const Color(0xFF1C1C1C), // Dark background color
        ),
        useMaterial3: true,
      ),
      // Define routes or just use the SplashScreen as the home
      home: const SplashScreen(),
    );
  }
}
