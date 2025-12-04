import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  final List<Map<String, dynamic>> notifications = [
    {
      "icon": Icons.local_offer_outlined,
      "title": "Flash Sale!",
      "subtitle": "25% off all dresses today only.",
      "time": "2h ago",
      "color": Colors.pinkAccent
    },
    {
      "icon": Icons.local_shipping_outlined,
      "title": "Your order has been...",
      "subtitle": "Track your order #12345 now.",
      "time": "1d ago",
      "color": Colors.pinkAccent
    },
    {
      "icon": Icons.auto_awesome,
      "title": "Back in Stock",
      "subtitle": "An item on your wishlist is available again.",
      "time": "3d ago",
      "color": Colors.pinkAccent
    },
    {
      "icon": Icons.favorite_border,
      "title": "Chloe liked your review",
      "subtitle": "See what’s new in their profile.",
      "time": "5d ago",
      "color": Colors.pinkAccent
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        title: const Text("Notifications"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.pink.shade50,
        foregroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          var n = notifications[index];
          return _buildNotificationCard(
            n["icon"],
            n["title"],
            n["subtitle"],
            n["time"],
            n["color"],
          );
        },
      ),
    );
  }

  /// ------------------ NOTIFICATION CARD ------------------

  Widget _buildNotificationCard(
    IconData icon,
    String title,
    String subtitle,
    String time,
    Color color,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300.withOpacity(0.3),
            blurRadius: 5,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// ICON
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 20),
          ),

          const SizedBox(width: 14),

          /// TEXTS
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// TITLE + TIME
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      time,
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
