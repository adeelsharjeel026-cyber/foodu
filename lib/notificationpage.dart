import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  // Notification Data
  final List<Map<String, dynamic>> notifications = const [
    {
      'icon': Icons.close, // 'X' icon for custom build
      'iconColor': Colors.red,
      'title': 'Orders Cancelled!',
      'date': '19 Dec, 2022 | 10:59 PM',
      'message':
          'You have canceled an order at Burger Hut. We apologize for your inconvenience. We will try to improve our service next time.',
      'isNew': true,
    },
    {
      'icon': Icons.shopping_bag,
      'iconColor': Colors.green,
      'title': 'Orders Successful!',
      'date': '19 Dec, 2022 | 10:49 PM',
      'message':
          'You have placed an order at Burger Hut and paid \$24. Your food will arrive soon. Enjoy our services.',
      'isNew': true,
    },
    {
      'icon': Icons.star,
      'iconColor': Colors.orange,
      'title': 'New Services Available!',
      'date': '14 Dec, 2022 | 10:52 AM',
      'message':
          'You can now make multiple food orders at one time. You can also cancel your orders.',
      'isNew': false,
    },
    {
      'icon': Icons.credit_card,
      'iconColor': Colors.blue,
      'title': 'Credit Card connected!',
      'date': '12 Dec, 2022 | 1:58 PM',
      'message':
          'Your credit card has been successfully linked with Foodu. Enjoy our services.',
      'isNew': false,
    },
    {
      'icon': Icons.person, // Image se match karne ke liye change kiya
      'iconColor': Colors.green, // Image se match karne ke liye change kiya
      'title': 'Account Setup Successful!',
      'date': '12 Dec, 2022 | 1:47 PM',
      'message':
          'Your account creation is successful. You can now experience our services.',
      'isNew': false,
    },
  ];

  // Custom Icon Widget jo Red Box mein 'X' icon banata hai
  Widget _buildCustomIcon(Map<String, dynamic> item) {
    // Agar Order Cancelled hai toh Box-X wala style do
    if (item['title'] == 'Orders Cancelled!') {
      return Container(
        // Outer circular background
        decoration: BoxDecoration(
          color: (item['iconColor'] as Color).withOpacity(0.2),
          shape: BoxShape.circle,
        ),
        padding: const EdgeInsets.all(12),
        child: Container(
          // Inner red square box
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: item['iconColor'], // Red color
            borderRadius: BorderRadius.circular(4),
          ),
          child: const Icon(
            Icons.close, // Box ke andar 'X'
            color: Colors.white,
            size: 18,
          ),
        ),
      );
    }

    // Baaki sab notifications ke liye Circular Avatar
    return CircleAvatar(
      backgroundColor: (item['iconColor'] as Color).withOpacity(0.2),
      radius: 25,
      child: Icon(item['icon'], color: item['iconColor'], size: 26),
    );
  }

  // --- Main Build Method ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF121212),
        elevation: 0,
        title: const Text(
          'Notification',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.more_horiz), onPressed: () {}),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final item = notifications[index];

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Icon, Title, Date ki Row
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Icon Widget (Customized)
                  _buildCustomIcon(item),

                  const SizedBox(width: 24),

                  // Title, Date aur New Tag
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title and New Tag Row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                item['title'],
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            if (item['isNew'])
                              Padding(
                                padding: const EdgeInsets.only(left: 8.0),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.green,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Text(
                                    'New',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),

                        const SizedBox(height: 4),

                        // Date
                        Text(
                          item['date'],
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 11.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 6),

              Padding(
                padding: const EdgeInsets.only(left: 0),
                child: Text(
                  item['message'],
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    height: 1.4,
                  ),
                ),
              ),

              // 3. Separator/Divider
              if (index < notifications.length - 1)
                const Padding(
                  padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
                ),
            ],
          );
        },
      ),
    );
  }
}
