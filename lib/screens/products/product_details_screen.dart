import 'package:flutter/material.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  String _selectedSize = 'M';
  bool _isFavorite = false;

  // Mock data for sizes
  final List<Map<String, dynamic>> sizes = [
    {'label': 'XS', 'isAvailable': true},
    {'label': 'S', 'isAvailable': true},
    {'label': 'M', 'isAvailable': true},
    {'label': 'L', 'isAvailable': false},
    {'label': 'XL', 'isAvailable': true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildImageArea(context),
                const SizedBox(height: 20),
                
                // Product Info Section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Silk Blouse',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        '\$120.00',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFF098B2),
                        ),
                      ),
                      const SizedBox(height: 20),
                      
                      // Size Selection
                      const Text(
                        'Size',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _buildSizeSelectionRow(),
                      const SizedBox(height: 20),
                      
                      // Description
                      _buildExpansionTile(
                        'Description',
                        'Elegant silk blouse with a flattering fit and delicate detailing. Perfect for both professional and casual settings.',
                      ),
                      _buildDivider(),
                      
                      // Material & Care
                      _buildExpansionTile(
                        'Material & Care',
                        '100% Mulberry Silk. Hand wash cold. Hang to dry. Iron on low heat.',
                      ),
                      _buildDivider(),
                      
                      // Shipping & Returns
                      _buildExpansionTile(
                        'Shipping & Returns',
                        'Free shipping on orders over \$100. 30-day return policy. Free returns within the US.',
                      ),
                      const SizedBox(height: 100), // Space for floating buttons
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Floating Action Buttons
          _buildFloatingActionButtons(),
        ],
      ),
    );
  }

  Widget _buildImageArea(BuildContext context) {
    // Determine the height for the image (e.g., 55% of screen height)
    final double imageHeight = MediaQuery.of(context).size.height * 0.55;

    return Stack(
      children: [
        // Product Image Placeholder
        Container(
          height: imageHeight,
          width: double.infinity,
          decoration: const BoxDecoration(
            color: Color(0xFFF0F0F0), // Light gray background
            // Add image decoration here (e.g., Image.asset or NetworkImage)
            image: DecorationImage(image: AssetImage('lib/assets/images/silk_blouse.png'), fit: BoxFit.cover),
          ),
          child: const Center(
            child: Text('Product Image', style: TextStyle(color: Colors.black38)),
          ),
        ),

        // Back and Heart Button Row (positioned over the image)
        Positioned(
          top: 40,
          left: 10,
          right: 10,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Back Button
              _buildIconButton(
                icon: Icons.arrow_back_ios,
                onPressed: () => Navigator.pop(context),
              ),
              // Favorite/Heart Button
              _buildIconButton(
                icon: _isFavorite ? Icons.favorite : Icons.favorite_border,
                onPressed: () {
                  setState(() {
                    _isFavorite = !_isFavorite;
                  });
                  // Navigate to wishlist if added
                  if (_isFavorite) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Added to wishlist!'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildIconButton({required IconData icon, required VoidCallback onPressed}) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 5,
          ),
        ],
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.black87, size: 20),
        onPressed: onPressed,
        padding: EdgeInsets.zero, // Remove default padding for tighter fit
        constraints: const BoxConstraints(),
      ),
    );
  }

  Widget _buildSizeSelectionRow() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: sizes.map((size) {
          final isSelected = _selectedSize == size['label'];
          return Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: GestureDetector(
              onTap: size['isAvailable'] ? () {
                setState(() {
                  _selectedSize = size['label'];
                });
              } : null,
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFFE9B5C5) : Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: isSelected ? const Color(0xFFE9B5C5) : Colors.black26,
                    width: 1,
                  ),
                ),
                child: Center(
                  child: Text(
                    size['label'],
                    style: TextStyle(
                      color: isSelected ? Colors.white : 
                             size['isAvailable'] ? Colors.black87 : Colors.black26,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildExpansionTile(String title, String content) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        tilePadding: EdgeInsets.zero,
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        trailing: const Icon(Icons.keyboard_arrow_down, color: Colors.black54),
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(bottom: 15.0, top: 5.0),
            child: Text(
              content,
              style: const TextStyle(
                color: Colors.black54,
                fontSize: 14,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 0.0),
      child: Divider(
        color: Colors.black12,
        height: 1,
      ),
    );
  }

  Widget _buildFloatingActionButtons() {
    return Positioned(
      bottom: 20,
      left: 20,
      right: 20,
      child: Column(
        children: [
          // Buy Now Button
          Container(
            height: 56,
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30.0),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF4A4A4A), // Dark gray
                  Color(0xFF6E6E6E), // Lighter gray
                ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF4A4A4A).withOpacity(0.4),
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
                  // Navigate to checkout screen
                  Navigator.pushNamed(context, '/checkout');
                },
                borderRadius: BorderRadius.circular(30.0),
                child: const Center(
                  child: Text(
                    'BUY NOW',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
          
          // Add to Cart Button
          Container(
            height: 56,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30.0),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFF098B2), // Darker pink at the left
                  Color(0xFFE9B5C5), // Lighter pink at the right
                ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFF098B2).withOpacity(0.4),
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
                  print('Added to Cart! Selected Size: $_selectedSize');
                  // Show a snackbar to confirm the item was added to cart
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Item added to cart!'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                  // Navigate to cart screen
                  Navigator.pushNamed(context, '/cart');
                },
                borderRadius: BorderRadius.circular(30.0),
                child: const Center(
                  child: Text(
                    'ADD TO CART',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}