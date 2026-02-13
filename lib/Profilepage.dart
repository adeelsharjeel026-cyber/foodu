import 'dart:io';
import 'package:flutter/material.dart';
import 'package:foodu/SetLocationPage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:country_picker/country_picker.dart';

// --- Custom Widget for the Stylish TextField ---
class CustomProfileInputField extends StatelessWidget {
  final String hintText;
  final Widget? suffixIcon;
  final Widget? prefixWidget;
  final bool isDropdown;
  final TextInputType keyboardType;

  const CustomProfileInputField({
    super.key,
    required this.hintText,
    this.suffixIcon,
    this.prefixWidget,
    this.isDropdown = false,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: prefixWidget != null
          ? const EdgeInsets.symmetric(horizontal: 0)
          : const EdgeInsets.symmetric(horizontal: 16),
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF1F1F1F),
        borderRadius: BorderRadius.circular(10),
      ),
      child: isDropdown
          ? DropdownButtonFormField<String>(
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: const TextStyle(color: Colors.white54),
                border: InputBorder.none,
                suffixIcon: const Icon(
                  Icons.keyboard_arrow_down,
                  color: Colors.white54,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
              ),
              isExpanded: true,
              style: const TextStyle(color: Colors.white, fontSize: 16),
              dropdownColor: const Color(0xFF1F1F1F),
              icon: const SizedBox.shrink(),
              items: <String>['Male', 'Female', 'Other'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {},
            )
          : Row(
              children: [
                if (prefixWidget != null) prefixWidget!,
                Expanded(
                  child: TextField(
                    keyboardType: keyboardType,
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                    decoration: InputDecoration(
                      hintText: hintText,
                      hintStyle: const TextStyle(color: Colors.white54),
                      border: InputBorder.none,
                      suffixIcon: suffixIcon,
                      contentPadding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

// --- Main Page Widget ---
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  File? _imageFile;
  Country? _selectedCountry;

  // Image picker instance
  final ImagePicker _picker = ImagePicker();

  // Function to pick image from gallery
  Future<void> _pickImage() async {
    final pickedImage = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedImage != null) {
      setState(() {
        _imageFile = File(pickedImage.path);
      });
    }
  }

  // Country picker selector widget
  Widget buildCountryCodeSelector() {
    return GestureDetector(
      onTap: () {
        showCountryPicker(
          context: context,
          showPhoneCode: true,
          onSelect: (Country country) {
            setState(() {
              _selectedCountry = country;
            });
          },
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(right: 8.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Text(
                  _selectedCountry?.flagEmoji ?? "🌍",
                  style: const TextStyle(fontSize: 24),
                ),
                const Icon(
                  Icons.keyboard_arrow_down,
                  color: Colors.white54,
                  size: 20,
                ),
              ],
            ),
            const SizedBox(width: 8),
            Container(height: 20, width: 1.5, color: Colors.white38),
            const SizedBox(width: 12),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF121212),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context); // Back to VerificationPage
          },
        ),
        title: const Text(
          "Fill Your Profile",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // --- Profile Avatar ---
            Center(
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  GestureDetector(
                    onTap: _pickImage,
                    child: CircleAvatar(
                      radius: 60,
                      backgroundColor: const Color(0xFF1F1F1F),
                      backgroundImage: _imageFile != null
                          ? FileImage(_imageFile!)
                          : null,
                      child: _imageFile == null
                          ? const Icon(
                              Icons.person,
                              size: 80,
                              color: Colors.white54,
                            )
                          : null,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.green.shade600,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFF121212),
                        width: 3,
                      ),
                    ),
                    child: const Icon(
                      Icons.edit,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            const CustomProfileInputField(hintText: "Full Name"),
            const SizedBox(height: 10),
            const CustomProfileInputField(hintText: "Nickname"),
            const SizedBox(height: 10),
            CustomProfileInputField(
              hintText: "Date of Birth",
              suffixIcon: const Icon(
                Icons.calendar_today_outlined,
                color: Colors.white54,
              ),
              keyboardType: TextInputType.datetime,
            ),
            const SizedBox(height: 10),
            CustomProfileInputField(
              hintText: "Email",
              suffixIcon: const Icon(Icons.mail_outline, color: Colors.white54),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 10),
            CustomProfileInputField(
              hintText: "Phone Number ",
              prefixWidget: buildCountryCodeSelector(),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 10),
            const CustomProfileInputField(hintText: "Gender", isDropdown: true),
            const SizedBox(height: 38),
            ElevatedButton(
              onPressed: () {
                // ✅ Navigate to SetLocationPage when tapped
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SetLocationPage(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade600,
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                "Continue",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
