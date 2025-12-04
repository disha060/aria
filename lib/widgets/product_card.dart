import 'package:aria/widgets/app_constants.dart';
import 'package:flutter/material.dart';

/// A reusable product card widget for displaying product information
/// 
/// This widget displays a product image, title, price, and favorite status.
/// It supports tap gestures for product selection and favoriting.
/// 
/// Example usage:
/// ```dart
/// ProductCard(
///   image: 'path/to/image.jpg',
///   title: 'Product Title',
///   price: '\$29.99',
///   isFavorite: false,
///   onTap: () => print('Product tapped'),
///   onFavoriteTap: () => print('Favorite toggled'),
/// )
/// ```
class ProductCard extends StatelessWidget {
  /// The path to the product image asset
  final String image;

  /// The product title
  final String title;

  /// The product price formatted as a string
  final String price;

  /// Whether the product is marked as favorite
  final bool isFavorite;

  /// Callback when the card is tapped
  final VoidCallback onTap;

  /// Callback when the favorite icon is tapped
  final VoidCallback onFavoriteTap;

  const ProductCard({
    super.key,
    required this.image,
    required this.title,
    required this.price,
    this.isFavorite = false,
    required this.onTap,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black12.withOpacity(0.05),
              blurRadius: 10,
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
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
                  child: Image.asset(
                    image,
                    height: 170,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: GestureDetector(
                    onTap: onFavoriteTap,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        size: 18,
                        color: isFavorite ? AppConstants.primaryPink : Colors.grey,
                      ),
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
                style: AppConstants.productTitleStyle,
              ),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                price,
                style: AppConstants.productPriceStyle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
