import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:foodu/LoginAccount.dart';
import 'package:foodu/SignupPage.dart';

// --- Custom Social Button Widget ---
class SocialButton extends StatelessWidget {
  final String? imagePath; // optional PNG path
  final IconData? icon; // optional Icon for Apple/other
  final String text;
  final VoidCallback? onPressed;

  const SocialButton({
    super.key,
    this.imagePath,
    this.icon,
    required this.text,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 55,
      decoration: BoxDecoration(
        color: const Color(0xFF2C2C2E),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white12),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed ?? () {},
          borderRadius: BorderRadius.circular(10),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // 1. Icon/Image Slot
                SizedBox(
                  width: 24,
                  child: Center(
                    child: (imagePath != null)
                        ? Image.asset(imagePath!, height: 24)
                        : (icon != null)
                        ? FaIcon(icon, color: Colors.white, size: 24)
                        : const SizedBox.shrink(),
                  ),
                ),

                // 2. Button Text
                Expanded(
                  child: Center(
                    child: Text(
                      text,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),

                // 3. Invisible Placeholder
                const SizedBox(width: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// --- Main LoginPage ---
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  static const String kFoodImage = "assets/images/Plant.png";
  static const String kFacebookIcon = "assets/images/Fb.png";
  static const String kGoogleIcon = "assets/images/google.png";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B2723),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Back button
                Align(
                  alignment: Alignment.topLeft,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),

                const SizedBox(height: 30),

                // Illustration image
                Center(child: Image.asset(kFoodImage, height: 180)),

                const SizedBox(height: 40),

                // Heading
                const Text(
                  "Let's You in",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 40),

                // Social login buttons
                SocialButton(
                  imagePath: kFacebookIcon,
                  text: "Continue With Facebook",
                  onPressed: () => print("Facebook Login"),
                ),
                const SizedBox(height: 15),

                SocialButton(
                  imagePath: kGoogleIcon,
                  text: "Continue With Google",
                  onPressed: () => print("Google Login"),
                ),
                const SizedBox(height: 15),

                SocialButton(
                  icon: FontAwesomeIcons.apple,
                  text: "Continue With Apple",
                  onPressed: () => print("Apple Login"),
                ),

                const SizedBox(height: 25),

                // Divider with OR
                Row(
                  children: [
                    Expanded(
                      child: Divider(color: Colors.grey[700], thickness: 1),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        "or",
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                    ),
                    Expanded(
                      child: Divider(color: Colors.grey[700], thickness: 1),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                // Get Started Button
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginAccountPage(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF38C172),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      "Get Started",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Bottom Sign Up text
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don’t have an account? ",
                      style: TextStyle(color: Colors.white70),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignupPage(),
                          ),
                        );
                      },
                      child: const Text(
                        "Sign up",
                        style: TextStyle(
                          color: Color(0xFF38C172),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30), // Extra space at bottom
              ],
            ),
          ),
        ),
      ),
    );
  }
}
