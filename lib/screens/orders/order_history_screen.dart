import 'package:flutter/material.dart';

class OrderHistoryScreen extends StatelessWidget {
  final List<Map<String, dynamic>> orders = [
    {
      "id": "12345-678",
      "date": "October 26, 2023",
      "amount": "\$145.50",
      "status": "Delivered",
      "color": Colors.green
    },
    {
      "id": "12345-142",
      "date": "October 15, 2023",
      "amount": "\$89.99",
      "status": "Processing",
      "color": Colors.orange
    },
    {
      "id": "12344-987",
      "date": "September 30, 2023",
      "amount": "\$212.00",
      "status": "Delivered",
      "color": Colors.green
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Order History"),
        elevation: 0,
        backgroundColor: Colors.grey[100],
        foregroundColor: Colors.black,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () {
            // Navigate to home screen since we used pushNamedAndRemoveUntil
            Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // Navigate to search screen
              Navigator.pushNamed(context, '/search');
            },
          )
        ],
      ),
      body: orders.isEmpty ? _buildEmptyState(context) : _buildOrderList(context),
    );
  }

  /// ---------------- ORDER LIST ----------------
  Widget _buildOrderList(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        var order = orders[index];
        return GestureDetector(
          onTap: () {
            // Navigate to order details screen
            // For now, we'll show a snackbar since we don't have an order details screen
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Order details would be shown here'),
                duration: Duration(seconds: 2),
              ),
            );
          },
          child: _buildOrderCard(
            order['id'],
            order['date'],
            order['amount'],
            order['status'],
            order['color'],
          ),
        );
      },
    );
  }

  Widget _buildOrderCard(
      String id, String date, String amount, String status, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 6,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// ORDER ID + STATUS
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Order #$id",
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: color,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              )
            ],
          ),

          const SizedBox(height: 6),
          Text(
            date,
            style: const TextStyle(color: Colors.grey, fontSize: 13),
          ),

          const SizedBox(height: 8),
          Text(
            amount,
            style: const TextStyle(
                fontSize: 15, fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: 6),
          const Align(
            alignment: Alignment.centerRight,
            child: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          )
        ],
      ),
    );
  }

  /// ---------------- EMPTY STATE ----------------
  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.receipt_long_rounded,
                size: 70, color: Colors.pink.shade200),

            const SizedBox(height: 16),
            const Text(
              "Your history is empty",
              style: TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 6),
            const Text(
              "Looks like you haven't placed an order yet. Let's find something you'll love!",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                // Navigate to home screen to start shopping
                Navigator.pushNamed(context, '/home');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                "Start Shopping",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            )
          ],
        ),
      ),
    );
  }
}