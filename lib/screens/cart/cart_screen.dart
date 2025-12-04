import 'package:aria/screens/widgets/bottom_nav_bar.dart';
import 'package:flutter/material.dart';

// --- Data Model for Cart Item ---
class CartItem {
  final String title;
  final String details; // Size, Color, Material
  final double price;
  final String imageName; // Placeholder for asset path
  int quantity;

  CartItem(this.title, this.details, this.price, this.imageName, this.quantity);
}

class MyCartScreen extends StatefulWidget {
  const MyCartScreen({super.key});

  @override
  State<MyCartScreen> createState() => _MyCartScreenState();
}

class _MyCartScreenState extends State<MyCartScreen> {
  List<CartItem> cartItems = [
    CartItem('Silk Blouse', 'Size: M, Color: Ivory', 120.00, 'silk_blouse.png', 1),
    CartItem('Floral Midi Skirt', 'Size: S, Color: Rose', 85.00, 'floral_midi_skirt.png', 1),
    CartItem('Pearl Drop Earrings', 'Material: 14k Gold', 95.00, 'pearl_drop_earrings.png', 1),
  ];

  double get subtotal => cartItems.fold(0.0, (sum, item) => sum + (item.price * item.quantity));
  final double shipping = 10.00;
  double get total => subtotal + shipping;

  void _updateQuantity(int index, int change) {
    setState(() {
      int currentQty = cartItems[index].quantity;
      if (currentQty + change > 0) {
        cartItems[index].quantity += change;
      } else if (currentQty + change == 0) {
        // Option to remove item if quantity drops to 0
        cartItems.removeAt(index);
      }
    });
  }

  void _removeItem(int index) {
    setState(() {
      cartItems.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F6F5), // Light purple/gray background
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'My Cart',
          style: TextStyle(
            color: Color(0xFFF098B2), // Soft pink title
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Color(0xFFF098B2)),
            onPressed: () {
              Navigator.pushNamed(context, '/notifications');
            },
          ),
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Color(0xFFF098B2)),
            onPressed: () {
              Navigator.pushNamed(context, '/wishlist');
            },
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          // 1. Cart Items List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(top: 10, bottom: 20),
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                return _buildCartItemCard(index, cartItems[index]);
              },
            ),
          ),

          // 2. Checkout Summary Section
          _buildCheckoutSummary(context),
        ],
      ),
      
      // Bottom Navigation
      bottomNavigationBar: const BottomNavBar(currentIndex: 2), // Wishlist index since cart is accessed from wishlist
    );
  }

  // --- Helper Widgets ---

  Widget _buildCartItemCard(int index, CartItem item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0, left: 15.0, right: 15.0),
      child: Container(
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: Colors.white, // White background for the card
          borderRadius: BorderRadius.circular(15.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              spreadRadius: 1,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Item Image
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: const Color(0xFFF7F7F7),
                borderRadius: BorderRadius.circular(10.0),
                image: DecorationImage(
                  image: AssetImage('lib/assets/images/${item.imageName}'),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(width: 15),

            // Item Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Flexible(
                        child: Text(
                          item.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      // Remove Button (X icon)
                      GestureDetector(
                        onTap: () => _removeItem(index),
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFECEE),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.close, size: 16, color: Colors.pinkAccent),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),

                  // Details
                  Text(
                    item.details,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  
                  // Price and Quantity Controls
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Price
                      Text(
                        '\$${item.price.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFF098B2), // Soft pink price
                        ),
                      ),
                      
                      // Quantity Control
                      _buildQuantityControl(index, item),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuantityControl(int index, CartItem item) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Minus Button
          GestureDetector(
            onTap: () => _updateQuantity(index, -1),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.0),
              child: Icon(Icons.remove, size: 18, color: Colors.black54),
            ),
          ),
          
          // Quantity Display
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6.0),
            child: Text(
              '${item.quantity}',
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
          ),
          
          // Plus Button
          GestureDetector(
            onTap: () => _updateQuantity(index, 1),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.0),
              child: Icon(Icons.add, size: 18, color: Colors.black54),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckoutSummary(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: const BoxDecoration(
        color: Colors.white, // White background for the summary box
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          // Summary Rows
          _buildSummaryRow('Subtotal', '\$${subtotal.toStringAsFixed(2)}', false),
          _buildSummaryRow('Shipping', '\$${shipping.toStringAsFixed(2)}', false),
          const SizedBox(height: 10),
          _buildSummaryRow('Total', '\$${total.toStringAsFixed(2)}', true),
          const SizedBox(height: 25),

          // Proceed to Checkout Button
          _buildGradientButton(
            onPressed: () {
              // Navigate to checkout screen
              Navigator.pushNamed(context, '/checkout');
            },
            text: 'Proceed to Checkout',
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, bool isTotal) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 20 : 16,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? Colors.black87 : Colors.black54,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 20 : 16,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
              color: isTotal ? Colors.black87 : Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGradientButton({required VoidCallback onPressed, required String text}) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30.0),
        gradient: const LinearGradient(
          colors: [
            Color(0xFFF098B2), // Darker pink at the left/top
            Color(0xFFE9B5C5), // Lighter pink at the right/bottom
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFF098B2).withOpacity(0.3),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(30.0),
          child: Center(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}