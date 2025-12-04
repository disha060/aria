import 'package:flutter/material.dart';

class AddressManagementScreen extends StatelessWidget {
  final List<Map<String, dynamic>> addresses = [
    {
      "name": "Jane Doe",
      "line1": "123 Blush Lane, Apt 4B",
      "city": "New York, NY 10001",
      "phone": "(555) 123-4567",
      "default": true,
    },
    {
      "name": "Jane Doe",
      "line1": "456 Rose Ave, Suite 12",
      "city": "Los Angeles, CA 90210",
      "phone": "(555) 987-6543",
      "default": false,
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Address Management"),
        centerTitle: true,
        backgroundColor: Colors.grey[100],
        elevation: 0,
        foregroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () {
            // Navigate back to profile screen
            Navigator.pop(context);
          },
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: addresses.length,
              itemBuilder: (context, index) {
                var a = addresses[index];
                return _buildAddressCard(
                  a["name"],
                  a["line1"],
                  a["city"],
                  a["phone"],
                  a["default"],
                );
              },
            ),
          ),

          /// ADD NEW ADDRESS BUTTON
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Navigate to add address screen
                  Navigator.pushNamed(context, '/add-address');
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  backgroundColor: Colors.pinkAccent,
                ),
                child: const Text(
                  "Add New Address",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ---------------- ADDRESS CARD ----------------

  Widget _buildAddressCard(
    String name,
    String line1,
    String city,
    String phone,
    bool isDefault,
  ) {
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
          /// NAME + ICONS
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),

                  if (isDefault) ...[
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.pink.shade50,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        "Default",
                        style: TextStyle(
                          color: Colors.pinkAccent,
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ],
              ),

              /// EDIT + DELETE ICONS
              Row(
                children: [
                  Icon(Icons.edit,
                      size: 18, color: Colors.purple.shade200),
                  const SizedBox(width: 12),
                  Icon(Icons.delete,
                      size: 18, color: Colors.pink.shade200),
                ],
              )
            ],
          ),

          const SizedBox(height: 12),

          Text(line1, style: const TextStyle(fontSize: 14)),
          Text(city, style: const TextStyle(fontSize: 14)),
          const SizedBox(height: 4),
          Text(phone,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
              )),
        ],
      ),
    );
  }
}