import 'package:flutter/material.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  // Helper method to create the custom clipboard illustration
  Widget _buildClipboardIcon() {
    // Defines the size and style constants
    const double clipboardSize = 150.0;
    const double rotationAngle = 0.05; // Slightly rotated in the image
    const Color darkGray = Color(0xFF2E2E2E);
    const Color lightGrayBorder = Color(0xFF4C4C4C);
    const Color greenClip = Color(0xFF1DB954);

    // Creates the back, slightly rotated clipboard
    final Widget backClipboard = Transform.rotate(
      angle: -rotationAngle,
      child: Container(
        width: clipboardSize * 0.9, // Slightly smaller
        height: clipboardSize * 1.2,
        decoration: BoxDecoration(
          color: darkGray,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: lightGrayBorder, width: 2.0),
        ),
      ),
    );

    // Creates the front clipboard (main one)
    final Widget frontClipboard = Container(
      width: clipboardSize,
      height: clipboardSize * 1.3,
      decoration: BoxDecoration(
        color: darkGray,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: lightGrayBorder, width: 2.0),
      ),
    );

    // Creates the green clip (small circle on top)
    Widget buildClip() {
      return Container(
        width: 16,
        height: 16,
        decoration: const BoxDecoration(
          color: greenClip,
          shape: BoxShape.circle,
        ),
      );
    }

    return SizedBox(
      width: clipboardSize * 1.5,
      height: clipboardSize * 1.5,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Back clipboard
          Positioned(top: 25, left: 20, child: backClipboard),
          // Front clipboard
          Positioned(top: 30, right: 20, child: frontClipboard),
          // Clip for back clipboard (simulated)
          Positioned(
            top: 18,
            left: 55,
            child: Transform.rotate(angle: -rotationAngle, child: buildClip()),
          ),
          // Clip for front clipboard
          Positioned(top: 22, right: 60, child: buildClip()),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const Color backgroundColor = Color(0xFF121212);

    const Color foregroundColor = Colors.white;

    const Color secondaryTextColor = Color(0xFFAAAAAA);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,

        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: foregroundColor),
          onPressed: () {},
        ),
        title: const Text(
          'My Cart',
          style: TextStyle(color: foregroundColor, fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: foregroundColor),
            onPressed: () {
              // Handle settings/options button
            },
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // The custom clipboard illustration
              _buildClipboardIcon(),
              const SizedBox(height: 40),
              // Main "Empty" text
              const Text(
                'Empty',
                style: TextStyle(
                  color: foregroundColor,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              // Secondary message text
              const Text(
                "You don't have any foods in cart at this time",
                textAlign: TextAlign.center,
                style: TextStyle(color: secondaryTextColor, fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
