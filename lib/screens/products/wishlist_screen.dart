import 'package:aria/screens/widgets/bottom_nav_bar.dart';
import 'package:flutter/material.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F6F5),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black87, size: 18),
          onPressed: () {
            // Navigate to home screen since we used pushNamedAndRemoveUntil
            Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
          },
        ),
        title: const Text(
          "Wishlist",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.black87, size: 22),
            onPressed: () {
              // Navigate to notifications screen
              Navigator.pushNamed(context, '/notifications');
            },
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(
              icon: const Icon(Icons.search, color: Colors.black87, size: 22),
              onPressed: () {
                // Show a message since search isn't fully implemented yet
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Search functionality coming soon!'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
            ),
          )
        ],
      ),

      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: wishlist.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 18,
          crossAxisSpacing: 16,
          childAspectRatio: 0.68,
        ),
        itemBuilder: (context, index) {
          final item = wishlist[index];
          return GestureDetector(
            onTap: () {
              // Navigate to product details screen when a wishlist item is tapped
              Navigator.pushNamed(context, '/product-details');
            },
            child: _wishlistCard(
              item["image"]!,
              item["name"]!,
              item["subtitle"]!,
              item["price"]!,
            ),
          );
        },
      ),
      
      // Bottom Navigation
      bottomNavigationBar: const BottomNavBar(currentIndex: 2),
    );
  }

  Widget _wishlistCard(String image, String title, String subtitle, String price) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                child: Image.asset(
                  image,
                  height: 160,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12.withOpacity(0.2),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.favorite,
                    color: Colors.pinkAccent,
                    size: 18,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
                height: 1.2,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              subtitle,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black54,
                height: 1.3,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          const SizedBox(height: 4),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              price,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFFF098B2),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}

final List<Map<String, String>> wishlist = [
  {
    "image": "lib/assets/images/dress.png",
    "name": "Aura",
    "subtitle": "Linen Maxi Dress",
    "price": "\$199.99"
  },
  {
    "image": "lib/assets/images/necklace.png",
    "name": "Eclat",
    "subtitle": "Golden Sun Pendant",
    "price": "\$249.00"
  },
  {
    "image": "lib/assets/images/heels.png",
    "name": "Couture Steps",
    "subtitle": "The Classic Pump",
    "price": "\$310.00"
  },
  {
    "image": "lib/assets/images/bag.png",
    "name": "Armadio",
    "subtitle": "Elena Shoulder Bag",
    "price": "\$425.00"
  },
];