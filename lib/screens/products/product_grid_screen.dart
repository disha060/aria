import 'package:flutter/material.dart';

// --- Data Model for a Product ---
class Product {
  final String title;
  final String price;
  final String imageName; // Placeholder for asset path
  final bool isFavorite;

  Product(this.title, this.price, this.imageName, {this.isFavorite = false});
}

class ProductGridScreen extends StatefulWidget {
  const ProductGridScreen({super.key});

  @override
  State<ProductGridScreen> createState() => _ProductGridScreenState();
}

class _ProductGridScreenState extends State<ProductGridScreen> {
  // Sample data for different categories
  final Map<String, List<Product>> _productsByCategory = {
    'Dresses': [
      Product('The Florence Silk Dress', '\$249.99', 'lib/assets/images/florence_silk_dress.png'),
      Product('The Amelie Gown', '\$319.99', 'lib/assets/images/amelie_gown.png'),
      Product('The Vienna Mini', '\$189.99', 'lib/assets/images/vienna_mini.png'),
      Product('The Aurelia Sundress', '\$210.00', 'lib/assets/images/aurelia_sundress.png'),
      Product('The Celine Wrap Dress', '\$255.00', 'lib/assets/images/celine_wrap_dress.png'),
      Product('The Margot Midi', '\$199.99', 'lib/assets/images/margot_midi.png'),
    ],
    'Tops': [
      Product('Cashmere Knit Top', '\$189.00', 'lib/assets/images/sweater.png'),
      Product('Silk Blouse', '\$129.99', 'lib/assets/images/silk_blouse.png'),
      // Using existing images for demo purposes
      Product('Blazer', '\$249.00', 'lib/assets/images/blazer.png'),
      Product('Silk Blouse 2', '\$129.99', 'lib/assets/images/silk_blouse2.png'),
    ],
    'Bottoms': [
      Product('Satin Midi Skirt', '\$129.00', 'lib/assets/images/satin_skirt.png'),
      Product('Pleated Trousers', '\$159.00', 'lib/assets/images/trousers.png'),
      // Using existing images for demo purposes
      Product('Floral Midi Skirt', '\$99.99', 'lib/assets/images/floral_midi_skirt.png'),
    ],
    'New Arrivals': [
      Product('The Florence Silk Dress', '\$249.99', 'lib/assets/images/florence_silk_dress.png'),
      Product('Cashmere Knit Top', '\$189.00', 'lib/assets/images/sweater.png'),
      Product('Satin Midi Skirt', '\$129.00', 'lib/assets/images/satin_skirt.png'),
      Product('The Amelie Gown', '\$319.99', 'lib/assets/images/amelie_gown.png'),
    ],
  };

  late String _category;
  late List<Product> _products;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    
    // Get the category from route arguments
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    _category = args?['category'] ?? 'Dresses';
    
    // Set products based on category
    _products = _productsByCategory[_category] ?? _productsByCategory['Dresses']!;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7), // Light background color
      
      // 1. Custom AppBar
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
          onPressed: () {
            // Handle back navigation
            Navigator.pop(context);
          },
        ),
        title: Text(
          _category,
          style: const TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 20,
            fontFamily: 'PlayfairDisplay', // Matching the previous style
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black87),
            onPressed: () {
              // Navigate to search screen
              Navigator.pushNamed(context, '/search');
            },
          ),
        ],
      ),
      
      body: Stack(
        children: [
          // 2. Product Grid View
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: GridView.builder(
              padding: const EdgeInsets.only(top: 10.0, bottom: 20.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // Two columns
                crossAxisSpacing: 10.0,
                mainAxisSpacing: 10.0,
                childAspectRatio: 0.6, // Ratio to make the cards taller
              ),
              itemCount: _products.length,
              itemBuilder: (context, index) {
                return _buildProductCard(context, _products[index]);
              },
            ),
          ),
          
          // 3. Floating Filter Button
          Positioned(
            top: 10,
            right: 15,
            child: _buildFilterButton(context),
          ),
        ],
      ),
    );
  }

  // --- Helper Widget for Product Card ---
  Widget _buildProductCard(BuildContext context, Product product) {
    return Card(
      elevation: 0, // Remove default card shadow
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      color: Colors.white,
      child: InkWell(
        onTap: () {
          print('Tapped on ${product.title}');
          // Navigate to product detail screen
          Navigator.pushNamed(context, '/product-details');
        },
        borderRadius: BorderRadius.circular(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Image and Heart Icon
            Stack(
              children: [
                // Product Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(15.0),
                  child: Image.asset(
                    product.imageName,
                    height: 190,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                
                // Heart Icon (Favorite)
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.8),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 3,
                        ),
                      ],
                    ),
                    child: Icon(
                      product.isFavorite ? Icons.favorite : Icons.favorite_border,
                      size: 20,
                      color: product.isFavorite ? const Color(0xFFF098B2) : Colors.black54,
                    ),
                  ),
                ),
              ],
            ),
            
            // Product Info
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    product.title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                  const SizedBox(height: 4),
                  // Price
                  Text(
                    product.price,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Helper Widget for Filter Button ---
  Widget _buildFilterButton(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(
        // Soft pink background color
        color: const Color(0xFFF098B2).withOpacity(0.95), 
        borderRadius: BorderRadius.circular(25.0),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFF098B2).withOpacity(0.4),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            // Navigate to filter screen
            Navigator.pushNamed(context, '/filter');
          },
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.filter_list,
                size: 20,
                color: Colors.white,
              ),
              SizedBox(width: 8),
              Text(
                'Filter',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}