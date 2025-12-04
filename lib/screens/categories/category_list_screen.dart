import 'package:aria/screens/widgets/bottom_nav_bar.dart';
import 'package:flutter/material.dart';

// Data model for the categories
class CategoryItem {
  final String title;
  final IconData icon;

  CategoryItem(this.title, this.icon);
}

class CategoriesScreen extends StatelessWidget {
  CategoriesScreen({super.key});

  // Define the list of categories displayed on the screen
  final List<CategoryItem> categories =  [
    CategoryItem('Dresses', Icons.dry_cleaning_outlined),
    CategoryItem('Tops', Icons.grid_view),
    CategoryItem('Handbags', Icons.shopping_bag_outlined),
    CategoryItem('Shoes', Icons.directions_walk_outlined),
    CategoryItem('Jewelry', Icons.diamond_outlined),
    CategoryItem('Outerwear', Icons.cloudy_snowing), // Closest to the cloud/rain icon
    CategoryItem('New Arrivals', Icons.spa_outlined), // Leaf/plant icon
    CategoryItem('Sale', Icons.local_offer_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7), // Light background color
      
      // 1. Custom AppBar
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F7F7),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
          onPressed: () {
            // Navigate to home screen since we used pushNamedAndRemoveUntil
            Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
          },
        ),
        title: const Text(
          'Categories',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.black54),
            onPressed: () {
              // Navigate to notifications screen
              Navigator.pushNamed(context, '/notifications');
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_bag_outlined, color: Colors.black87),
            onPressed: () {
              // Handle shopping bag action
            },
          ),
        ],
      ),
      
      body: Column(
        children: <Widget>[
          // 2. Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const TextField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search, color: Colors.black38),
                  hintText: 'Search categories...',
                  hintStyle: TextStyle(color: Colors.black38),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 15.0),
                ),
              ),
            ),
          ),
          
          const SizedBox(height: 10),

          // 3. Categories Grid
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: GridView.builder(
                padding: const EdgeInsets.only(top: 0, bottom: 20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // Two tiles per row
                  crossAxisSpacing: 16.0,
                  mainAxisSpacing: 16.0,
                  childAspectRatio: 1.0, // Square tiles
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return _buildCategoryTile(context, categories[index]);
                },
              ),
            ),
          ),
        ],
      ),
      
      // Bottom Navigation
      bottomNavigationBar: const BottomNavBar(currentIndex: 1),
    );
  }

  // --- Helper Widget for Category Tile ---
  Widget _buildCategoryTile(BuildContext context, CategoryItem item) {
    return Container(
      decoration: BoxDecoration(
        // Soft pink background color
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.0),
        // Subtle box shadow for the 'lifted' look
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            // Navigate to products screen when a category is tapped
            Navigator.pushNamed(context, '/products');
          },
          borderRadius: BorderRadius.circular(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Category Icon (Light pink/faint color)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFAEBEF),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  item.icon,
                  size: 40,
                  color: const Color(0xFFF098B2), // Soft pink icon
                ),
              ),
              const SizedBox(height: 12),
              // Category Title
              Text(
                item.title,
                style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}