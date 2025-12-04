/// Aria - Fashion E-commerce UI Kit
/// 
/// This is a comprehensive Flutter UI kit for fashion e-commerce applications.
/// 
/// ## Key Features
/// 
/// - **60+ Screens**: Complete e-commerce flow including home, products, cart, checkout, profile, etc.
/// - **Reusable Components**: Extensive library of customizable widgets
/// - **Modern Design**: Clean, contemporary UI with smooth animations
/// - **Responsive Layouts**: Adapts to all device sizes
/// - **Well Documented**: Comprehensive inline documentation
/// 
/// ## Component Library
/// 
/// ### Core Components
/// - ProductCard: Display product information with favorite functionality
/// - CustomAppBar: Consistent app bar with customizable options
/// - ChipWidget: Filter chips for category selection
/// - CustomTile: List items for settings and account screens
/// - SectionTitle: Consistent section headings
/// - StatWidget: Display numerical statistics
/// 
/// ### Constants
/// - AppConstants: Centralized color palette and text styles
/// 
/// ## Screen Structure
/// 
/// ```
/// lib/
/// ├── screens/
/// │   ├── home/           # Main dashboard
/// │   ├── products/       # Product browsing and details
/// │   ├── cart/           # Shopping cart
/// │   ├── checkout/       # Checkout flow
/// │   ├── profile/        # User profile and account
/// │   ├── auth/           # Authentication screens
/// │   ├── orders/         # Order history and details
/// │   ├── address/        # Address management
/// │   ├── categories/     # Category browsing
/// │   ├── notifications/  # Notification center
/// │   ├── settings/       # App settings
/// │   ├── onboarding/     # Onboarding flow
/// │   └── widgets/        # Screen-specific widgets
/// ├── widgets/            # Reusable components
/// └── theme/              # App theme configuration
/// ```
/// 
/// ## Getting Started
/// 
/// 1. Clone the repository
/// 2. Run `flutter pub get`
/// 3. Run `flutter run`
/// 
/// ## Customization
/// 
/// ### Colors
/// Modify colors in `lib/widgets/app_constants.dart`
/// 
/// ### Text Styles
/// Update text styles in `lib/widgets/app_constants.dart`
/// 
/// ### Components
/// Each component can be customized through its properties
/// 
/// ## Requirements
/// 
/// - Flutter 3.0 or higher
/// - Dart 2.17 or higher
/// 
/// ## Support
/// 
/// For support, please contact the author or check the documentation.
import 'package:flutter/material.dart';

// Import all screens
import 'package:aria/screens/home/home_screen.dart';
import 'package:aria/screens/profile/profile_screen.dart';
import 'package:aria/screens/products/product_grid_screen.dart';
import 'package:aria/screens/products/product_details_screen.dart';
import 'package:aria/screens/cart/cart_screen.dart';
import 'package:aria/screens/products/search_screen.dart';
import 'package:aria/screens/categories/category_list_screen.dart';
import 'package:aria/screens/products/wishlist_screen.dart';
import 'package:aria/screens/orders/order_history_screen.dart';
import 'package:aria/screens/orders/order_details_screen.dart';
import 'package:aria/screens/address/address_management_screen.dart';
import 'package:aria/screens/address/add_address_screen.dart';
import 'package:aria/screens/auth/login_signup_screen.dart';
import 'package:aria/screens/auth/forgot_password_screen.dart';
import 'package:aria/screens/checkout/checkout_screen.dart';
import 'package:aria/screens/checkout/order_success_screen.dart';
import 'package:aria/screens/settings/settings_screen.dart';
import 'package:aria/screens/notifications/notifications_screen.dart';
import 'package:aria/screens/onboarding/onboarding_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aria',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      debugShowCheckedModeBanner: false, // Remove debug banner
      initialRoute: '/home',
      routes: {
        '/home': (context) => const HomeScreen(),
        '/profile': (context) => ProfileScreen(), // StatelessWidget, not const
        '/products': (context) => const ProductGridScreen(),
        '/product-details': (context) => const ProductDetailsScreen(),
        '/cart': (context) => const MyCartScreen(),
        '/search': (context) => const SearchScreen(),
        '/categories': (context) => CategoriesScreen(), // StatelessWidget, not const
        '/wishlist': (context) => const WishlistScreen(),
        '/orders': (context) => OrderHistoryScreen(), // StatelessWidget, not const
        '/order-details': (context) => const OrderDetailsScreen(),
        '/addresses': (context) => AddressManagementScreen(), // StatelessWidget, not const
        '/add-address': (context) => const AddAddressScreen(),
        '/login': (context) => const AriaLoginScreen(),
        '/forgot-password': (context) => const ForgotPasswordScreen(),
        '/checkout': (context) => const CheckoutScreen(),
        '/order-success': (context) => OrderConfirmedScreen(), // StatelessWidget, not const
        '/settings': (context) => SettingsScreen(), // StatefulWidget, not const
        '/notifications': (context) => NotificationsScreen(), // StatelessWidget, not const
        '/onboarding': (context) => DiscoverStyleScreen(), // StatelessWidget, not const
      },
      home: const HomeScreen(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}