import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.grey.shade100,
        foregroundColor: Colors.black,
        centerTitle: true,
        title: const Text(
          "Settings",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () {
            // Navigate to home screen since we used pushNamedAndRemoveUntil
            Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              Navigator.pushNamed(context, '/notifications');
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// ---------------- PROFILE SECTION ----------------
            _buildProfileCard(),

            const SizedBox(height: 20),
            _buildLabel("ACCOUNT"),

            _buildSettingsCard([
              _buildTile(Icons.person_outline, "Edit Profile"),
              _buildTile(Icons.lock_outline, "Change Password"),
              _buildTile(Icons.credit_card_outlined, "Payment Methods"),
              _buildTile(Icons.local_shipping_outlined, "Shipping Addresses"),
            ]),

            const SizedBox(height: 20),
            _buildLabel("PREFERENCES"),

            _buildSettingsCard([
              _buildToggleTile(Icons.notifications_none, "Notifications"),
              _buildTile(Icons.language_outlined, "Language"),
            ]),

            const SizedBox(height: 20),

            /// Logout
            _buildSettingsCard([
              _buildTile(Icons.logout, "Log Out",
                  iconColor: Colors.pinkAccent),
            ]),

            const SizedBox(height: 16),

            /// Delete
            _buildSettingsCard([
              _buildTile(Icons.delete_outline, "Delete Account",
                  iconColor: Colors.redAccent),
            ]),
          ],
        ),
      ),
    );
  }

  /// ---------------- PROFILE CARD ----------------
  Widget _buildProfileCard() {
    return GestureDetector(
      onTap: () {
        // Navigate to profile screen
        Navigator.pushNamed(context, '/profile');
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: _boxDecoration(),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundImage: AssetImage('lib/assets/images/avatar.png'),
            ),
            const SizedBox(width: 16),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Amelia Rose",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                ),
                SizedBox(height: 4),
                Text(
                  "View Profile",
                  style: TextStyle(
                    color: Colors.pinkAccent,
                    fontSize: 13,
                  ),
                ),
              ],
            ),

            const Spacer(),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  /// ---------------- LABEL ----------------
  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 13,
          color: Colors.grey,
        ),
      ),
    );
  }

  /// ---------------- SETTINGS CARD ----------------
  Widget _buildSettingsCard(List<Widget> children) {
    return Container(
      decoration: _boxDecoration(),
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        children: children,
      ),
    );
  }

  /// ---------------- SIMPLE TILE ----------------
  Widget _buildTile(IconData icon, String title, {Color? iconColor}) {
    VoidCallback? onTapHandler;
    
    // Add specific navigation handlers for certain tiles
    if (title == "Edit Profile") {
      onTapHandler = () {
        Navigator.pushNamed(context, '/edit-profile');
      };
    } else if (title == "Shipping Addresses") {
      onTapHandler = () {
        Navigator.pushNamed(context, '/addresses');
      };
    } else if (title == "Log Out") {
      onTapHandler = () {
        // Navigate back to login screen
        Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
      };
    } else {
      // For other tiles, show a message since they aren't fully implemented yet
      onTapHandler = () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('This feature is coming soon!'),
            duration: Duration(seconds: 2),
          ),
        );
      };
    }
    
    return ListTile(
      leading: Icon(icon, color: iconColor ?? Colors.purple.shade200),
      title: Text(title, style: const TextStyle(fontSize: 15)),
      trailing: const Icon(Icons.arrow_forward_ios,
          size: 16, color: Colors.grey),
      onTap: onTapHandler,
    );
  }

  /// ---------------- TOGGLE TILE ----------------
  Widget _buildToggleTile(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.purple.shade200),
      title: Text(title, style: const TextStyle(fontSize: 15)),
      trailing: Switch(
        value: notificationsEnabled,
        activeColor: Colors.pinkAccent,
        onChanged: (val) {
          setState(() => notificationsEnabled = val);
        },
      ),
    );
  }

  /// ---------------- BOX DECORATION ----------------
  BoxDecoration _boxDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.shade300.withOpacity(0.4),
          offset: const Offset(0, 3),
          blurRadius: 6,
        ),
      ],
    );
  }
}
