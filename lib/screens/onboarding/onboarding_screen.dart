import 'package:flutter/material.dart';

class DiscoverStyleScreen extends StatelessWidget {
  const DiscoverStyleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Determine the size of the screen for responsive layout
    final Size screenSize = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        // 1. Background Gradient
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF7F5F9), // Very light purple/gray at the top
              Color(0xFFE6DCEF), // Light purple at the bottom
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                // Spacing from the top (Optional: Adjust for precise look)
                SizedBox(height: screenSize.height * 0.05),

                // 2. Image Placeholder Area
                Center(
                  child: Container(
                    width: screenSize.width * 0.8,
                    height: screenSize.height * 0.45,
                    // The actual image goes here. Since I can't access local files,
                    // I'll use a placeholder structure mimicking the shape and colors.
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFECE1), // Light orange background of the drawing
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    child: Center(
                      // Replace this with your actual image asset (e.g., AssetImage)
                      // For a simple line drawing, you might use a PNG or SVG asset.
                      child: Image.asset(
                        'lib/assets/images/onboarding.png', // **Replace with your asset path**
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),

                // Spacer to push text and button towards the bottom
                const Spacer(),

                // 3. Main Title Text
                const Text(
                  'Discover Your Style',
                  style: TextStyle(
                    fontFamily: 'PlayfairDisplay', // Use a stylish serif font
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 8),

                // 4. Subtitle Text
                const Text(
                  'Your personal fashion journey starts here.',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 40),

                // 5. Next Button
                SizedBox(
                  height: 56,
                  child: TextButton(
                    onPressed: () {
                      // Navigate to login screen
                      Navigator.pushReplacementNamed(context, '/login');
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: const Color(0xFFE9B5C5), // Soft pink color
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30.0), // Pill-shaped button
                      ),
                    ),
                    child: const Text(
                      'Next',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white, // White text for contrast
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // 6. Skip Text
                Center(
                  child: TextButton(
                    onPressed: () {
                      // Skip onboarding and go directly to home screen
                      Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
                    },
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),

                // Final spacing
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}