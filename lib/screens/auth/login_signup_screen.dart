import 'package:flutter/material.dart';

// --- Custom Clipper for the Curved Header ---
class HeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final Path path = Path();
    path.lineTo(0, size.height * 0.7); // Start slightly above the bottom edge
    
    // First curve (control point 1)
    path.quadraticBezierTo(
      size.width * 0.25, // x1
      size.height,        // y1
      size.width * 0.5,   // x2
      size.height * 0.8,  // y2
    );

    // Second curve (control point 2)
    path.quadraticBezierTo(
      size.width * 0.75, // x1
      size.height * 0.6, // y1
      size.width,        // x2
      size.height * 0.7, // y2
    );

    path.lineTo(size.width, 0); // Line up to the top right corner
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

// --- Main Login Screen Widget ---
class AriaLoginScreen extends StatelessWidget {
  const AriaLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;

    return Scaffold(
      // Light gray/white background color
      backgroundColor: const Color(0xFFF7F7F7), 
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            // 1. Header Section with Custom Curve
            ClipPath(
              clipper: HeaderClipper(),
              child: Container(
                height: screenSize.height * 0.25, // Height of the header area
                width: screenSize.width,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFFFFECEE), // Top light pink
                      Color(0xFFFFDFE1), // Bottom slightly darker pink
                    ],
                  ),
                ),
                child: const SafeArea(
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: 20.0),
                      child: Text(
                        'Aria',
                        style: TextStyle(
                          fontFamily: 'PlayfairDisplay', // Use a decorative serif font
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF5A5A5A), // Dark gray/black
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // 2. Form Fields Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const SizedBox(height: 30),

                  // Email Address Label and Input
                  _buildLabel('Email Address'),
                  const SizedBox(height: 8),
                  _buildTextField(hintText: 'Enter your email'),

                  const SizedBox(height: 20),

                  // Password Label and Input
                  _buildLabel('Password'),
                  const SizedBox(height: 8),
                  _buildPasswordField(hintText: 'Enter your password'),

                  const SizedBox(height: 10),

                  // Forgot Password Link
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        // Navigate to forgot password screen
                        Navigator.pushNamed(context, '/forgot-password');
                      },
                      child: const Text(
                        'Forgot Password?',
                        style: TextStyle(
                          color: Color(0xFFE9B5C5), // Soft pink color
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Login Button with Gradient
                  _buildGradientButton(
                    onPressed: () {
                      // Navigate to home screen after login
                      Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
                    },
                    text: 'Login',
                  ),

                  const SizedBox(height: 100), // Spacing before the bottom link

                  // Don't have an account? Sign Up
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Don't have an account? ",
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: 15,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            // For now, we'll just show a message since signup isn't implemented yet
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Sign up functionality coming soon!'),
                                duration: Duration(seconds: 2),
                              ),
                            );
                          },
                          child: const Text(
                            "Sign Up",
                            style: TextStyle(
                              color: Color(0xFFE9B5C5), // Soft pink color
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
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

  // --- Helper Widgets ---

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildTextField({required String hintText}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(color: Colors.black38),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        ),
        keyboardType: TextInputType.emailAddress,
      ),
    );
  }

  Widget _buildPasswordField({required String hintText}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        obscureText: true,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(color: Colors.black38),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          suffixIcon: const Icon(
            Icons.remove_red_eye_outlined, // Eye icon for password visibility
            color: Colors.black38,
          ),
        ),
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
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFF098B2).withOpacity(0.3),
            spreadRadius: 2,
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