import 'package:flutter/material.dart';

class AppRoutes {
  static const splash = '/';
  static const login = '/login';
  static const registration = '/registration';
  static const home = '/home';
  static const products = '/products';
  static const productDetails = '/product-details';
  static const cart = '/cart';
  static const checkout = '/checkout';
  static const profile = '/profile';
  static const info = '/info';
  static const orderHistory = '/order-history';
}

class AppColors {
  // Warm blush & rose palette for Sarafa Fashionmart
  static const background = Color(0xFFFDF8F5);
  static const surface = Color(0xFFF5EDE8);
  static const surfaceAlt = Color(0xFFEDE0D8);
  static const surfaceContainerLow = Color(0xFFF8F1EC);
  static const surfaceContainerLowest = Color(0xFFFFFFFF);
  static const surfaceContainerHigh = Color(0xFFE8DDD6);
  static const surfaceContainerHighest = Color(0xFFE0D3CB);
  static const ink = Color(0xFF1A1118);
  static const muted = Color(0xFF7A6672);
  static const rose = Color(0xFF9B3B5C);
  static const border = Color(0x221A1118);
  static const success = Color(0xFF2B6C4A);
  static const danger = Color(0xFFBA1A1A);

  static Color? get gold => null;
}

class AppAssets {
  static const hero = 'assets/images/hero.jpg';
  static const overcoat = 'assets/images/overcoat.jpg';
  static const dress = 'assets/images/dress.jpg';
  static const dress2 = 'assets/images/dress2.jpg';
  static const bag = 'assets/images/bag.jpg';
  static const boots = 'assets/images/boots.jpg';
  static const boots2 = 'assets/images/boots2.jpg';
  static const tee = 'assets/images/tee.jpg';
  static const profile = 'assets/images/profile.jpg';
}

class AppData {
  static const categories = <String>[
    'All',
    'Dresses',
    'Outerwear',
    'Footwear',
    'Accessories',
  ];
}
