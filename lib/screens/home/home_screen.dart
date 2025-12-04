import 'package:aria/screens/widgets/bottom_nav_bar.dart';
import 'package:aria/widgets/app_constants.dart';
import 'package:aria/widgets/chip_widget.dart';
import 'package:aria/widgets/product_card.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // --- Dummy Product Data ---
  static final List<Map<String, String>> _products = [
    {
      "image": "lib/assets/images/satin_skirt.png",
      "title": "Satin Midi Skirt",
      "price": "\$129.00"
    },
    {
      "image": "lib/assets/images/blazer.png",
      "title": "Linen Blend Blazer",
      "price": "\$249.00"
    },
    {
      "image": "lib/assets/images/sweater.png",
      "title": "Cashmere Knit Top",
      "price": "\$189.00"
    },
    {
      "image": "lib/assets/images/trousers.png",
      "title": "Pleated Trousers",
      "price": "\$159.00"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.lightBackgroundColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "Aria",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: () {
                // Navigate to search screen
                Navigator.pushNamed(context, '/search');
              },
              child: const Icon(Icons.search, color: Colors.black54),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: () {
                // Navigate to cart screen
                Navigator.pushNamed(context, '/cart');
              },
              child: const Icon(Icons.shopping_cart_outlined, color: Colors.black54),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Promo Banner ---
            LayoutBuilder(
              builder: (context, constraints) {
                // Calculate responsive sizes to prevent overflow
                double maxWidth = constraints.maxWidth;
                double responsiveHeight = maxWidth * 0.4;
                double responsivePadding = maxWidth * 0.04;
                double titleFontSize = (maxWidth * 0.07).clamp(16.0, 24.0);
                double buttonFontSize = (maxWidth * 0.04).clamp(12.0, 16.0);
                double buttonHPadding = (maxWidth * 0.04).clamp(12.0, 24.0);
                double buttonVPadding = (maxWidth * 0.02).clamp(6.0, 12.0);
                double spacing = (maxWidth * 0.02).clamp(8.0, 16.0);

                return GestureDetector(
                  onTap: () {
                    // Navigate to products screen when banner is tapped
                    Navigator.pushNamed(context, '/products');
                  },
                  child: Container(
                    width: maxWidth,
                    height: responsiveHeight,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: const LinearGradient(
                        colors: [AppConstants.promoBannerGradientStart, AppConstants.promoBannerGradientEnd],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(responsivePadding),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "The Spring ’25\nCollection is Here",
                            style: TextStyle(
                              fontSize: titleFontSize,
                              fontWeight: FontWeight.w600,
                              height: 1.3,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(height: spacing),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: buttonHPadding,
                              vertical: buttonVPadding,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Text(
                              "Shop Now",
                              style: TextStyle(
                                fontSize: buttonFontSize,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 16),

            // --- Filter Chips ---
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  ChipWidget(
                    label: "New Arrivals",
                    onTap: () {
                      // Navigate to products screen with category filter
                      Navigator.pushNamed(context, '/products', arguments: {'category': "New Arrivals"});
                    },
                  ),
                  ChipWidget(
                    label: "Dresses",
                    onTap: () {
                      // Navigate to products screen with category filter
                      Navigator.pushNamed(context, '/products', arguments: {'category': "Dresses"});
                    },
                  ),
                  ChipWidget(
                    label: "Tops",
                    onTap: () {
                      // Navigate to products screen with category filter
                      Navigator.pushNamed(context, '/products', arguments: {'category': "Tops"});
                    },
                  ),
                  ChipWidget(
                    label: "Bottoms",
                    onTap: () {
                      // Navigate to products screen with category filter
                      Navigator.pushNamed(context, '/products', arguments: {'category': "Bottoms"});
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Featured Products",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),

            // --- Product Grid ---
            Builder(
              builder: (context) {
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _products.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.68,
                  ),
                  itemBuilder: (context, index) {
                    return _ProductCardWrapper(
                      product: _products[index],
                      index: index,
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),

      // Bottom Navigation
      bottomNavigationBar: const BottomNavBar(currentIndex: 0),
    );
  }
}

// --- Product Card Wrapper with State Management ---
class _ProductCardWrapper extends StatefulWidget {
  final Map<String, String> product;
  final int index;

  const _ProductCardWrapper({required this.product, required this.index});

  @override
  State<_ProductCardWrapper> createState() => _ProductCardWrapperState();
}

class _ProductCardWrapperState extends State<_ProductCardWrapper> {
  // Track favorite status for each product
  static final List<bool> _isFavorite = List.generate(HomeScreen._products.length, (index) => false);

  @override
  Widget build(BuildContext context) {
    final item = widget.product;
    return ProductCard(
      image: item["image"]!,
      title: item["title"]!,
      price: item["price"]!,
      isFavorite: _isFavorite[widget.index],
      onTap: () {
        // Navigate to product details screen when a product card is tapped
        Navigator.pushNamed(context, '/product-details');
      },
      onFavoriteTap: () {
        setState(() {
          _isFavorite[widget.index] = !_isFavorite[widget.index];
        });

        // Show snackbar when tapping heart icon
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_isFavorite[widget.index] 
                ? 'Added to wishlist!' 
                : 'Removed from wishlist!'),
            duration: const Duration(seconds: 2),
          ),
        );
      },
    );
  }
}