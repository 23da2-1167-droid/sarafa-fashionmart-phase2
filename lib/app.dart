import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'providers/fashion_store.dart';
import 'models/product.dart';
import 'providers/fashion_store_scope.dart';
import 'screens/cart_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/info_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/product_details_screen.dart';
import 'screens/product_listing_screen.dart';
import 'screens/registration_screen.dart';
import 'screens/order_history_screen.dart';
import 'screens/splash_screen.dart';
import 'utils/constants.dart';

class FashionStoreApp extends StatelessWidget {
  FashionStoreApp({super.key});

  final FashionStoreState _store = FashionStoreState();

  @override
  Widget build(BuildContext context) {
    final baseTheme = ThemeData.light(useMaterial3: true);
    final cormorantTheme = GoogleFonts.cormorantGaramondTextTheme(baseTheme.textTheme)
        .apply(bodyColor: AppColors.ink, displayColor: AppColors.ink);
    final latoTheme = GoogleFonts.latoTextTheme(baseTheme.textTheme)
        .apply(bodyColor: AppColors.ink, displayColor: AppColors.ink);

    final theme = baseTheme.copyWith(
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.rose,
        brightness: Brightness.light,
        surface: AppColors.background,
      ).copyWith(
        primary: AppColors.ink,
        secondary: AppColors.rose,
        surface: AppColors.background,
        onSurface: AppColors.ink,
        error: AppColors.danger,
      ),
      scaffoldBackgroundColor: AppColors.background,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.ink,
        elevation: 0,
        centerTitle: true,
        scrolledUnderElevation: 0,
      ),
      dividerTheme: const DividerThemeData(color: AppColors.border),
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: AppColors.background,
        labelTextStyle: WidgetStatePropertyAll(
          TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.0,
          ),
        ),
      ),
      textTheme: baseTheme.textTheme.copyWith(
        headlineLarge: cormorantTheme.headlineLarge?.copyWith(
          fontSize: 42,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
          letterSpacing: -0.3,
        ),
        headlineMedium: cormorantTheme.headlineMedium?.copyWith(
          fontSize: 34,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
        ),
        titleLarge: cormorantTheme.titleLarge?.copyWith(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
        ),
        bodyLarge: latoTheme.bodyLarge?.copyWith(
          fontSize: 16,
          height: 1.55,
          color: AppColors.ink,
        ),
        bodyMedium: latoTheme.bodyMedium?.copyWith(
          fontSize: 14,
          height: 1.5,
          color: AppColors.muted,
        ),
        labelLarge: latoTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: 1.6,
        ),
      ),
    );

    return FashionStoreScope(
      notifier: _store,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Sarafa Fashionmart',
        theme: theme,
        initialRoute: AppRoutes.splash,
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case AppRoutes.splash:
              return MaterialPageRoute(builder: (_) => const SplashScreen());
            case AppRoutes.login:
              return MaterialPageRoute(builder: (_) => const LoginScreen());
            case AppRoutes.registration:
              return MaterialPageRoute(
                builder: (_) => const RegistrationScreen(),
              );
            case AppRoutes.home:
              return MaterialPageRoute(builder: (_) => const HomeScreen());
            case AppRoutes.products:
              return MaterialPageRoute(builder: (_) => const ProductListingScreen());
            case AppRoutes.productDetails:
              final product = settings.arguments as Product;
              return MaterialPageRoute(
                builder: (_) => ProductDetailsScreen(product: product),
              );
            case AppRoutes.cart:
              return MaterialPageRoute(builder: (_) => const CartScreen());
            case AppRoutes.checkout:
              return MaterialPageRoute(builder: (_) => const CheckoutScreen());
            case AppRoutes.profile:
              return MaterialPageRoute(builder: (_) => const ProfileScreen());
            case AppRoutes.orderHistory:
              return MaterialPageRoute(builder: (_) => const OrderHistoryScreen());
            case AppRoutes.info:
              final args = settings.arguments as InfoScreenArgs;
              return MaterialPageRoute(
                builder: (_) => InfoScreen(title: args.title, body: args.body),
              );
            default:
              return MaterialPageRoute(builder: (_) => const LoginScreen());
          }
        },
      ),
    );
  }
}
