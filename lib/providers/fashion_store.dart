import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/product.dart';
import '../models/user.dart';
import '../utils/constants.dart';

class FashionStoreState extends ChangeNotifier {
  FashionStoreState() : _products = _seedProducts();

  final List<Product> _products;
  final Map<String, int> _cartQuantities = <String, int>{};

  bool _isAuthenticated = false;
  String _selectedCategory = AppData.categories.first;
  UserProfile _user = const UserProfile(
    name: 'Aisha Rahman',
    email: 'aisha@sarafafashionmart.com',
    membershipTier: 'Premium Member',
    location: 'Colombo, Sri Lanka',
  );

  bool get isAuthenticated => _isAuthenticated;
  String get selectedCategory => _selectedCategory;
  UserProfile get user => _user;
  List<Product> get products => List.unmodifiable(_products);
  List<Product> get featuredProducts =>
      _products.where((product) => product.featured).toList(growable: false);

  List<Product> get filteredProducts {
    if (_selectedCategory == AppData.categories.first) {
      return products;
    }
    return _products
        .where((product) => product.category == _selectedCategory)
        .toList(growable: false);
  }

  List<CartItem> get cartItems {
    return _products
        .where((product) => _cartQuantities.containsKey(product.id))
        .map((product) => CartItem(
              product: product,
              quantity: _cartQuantities[product.id] ?? 0,
            ))
        .toList(growable: false);
  }

  double get cartSubtotal =>
      cartItems.fold<double>(0, (sum, item) => sum + item.lineTotal);

  double get cartTax => cartSubtotal * 0.08;

  double get cartTotal => cartSubtotal + cartTax;

  Product productById(String id) {
    return _products.firstWhere((product) => product.id == id);
  }

  void selectCategory(String category) {
    if (_selectedCategory == category) {
      return;
    }
    _selectedCategory = category;
    notifyListeners();
  }

  void login({required String email, required String password}) {
    _isAuthenticated = true;
    _user = _user.copyWith(email: email);
    notifyListeners();
  }

  void register({
    required String name,
    required String email,
    required String password,
  }) {
    _isAuthenticated = true;
    _user = UserProfile(
      name: name,
      email: email,
      membershipTier: 'Member',
      location: 'Colombo, Sri Lanka',
    );
    notifyListeners();
  }

  void logout() {
    _isAuthenticated = false;
    _cartQuantities.clear();
    notifyListeners();
  }

  void updateProfile({required String name, required String email}) {
    _user = _user.copyWith(name: name, email: email);
    notifyListeners();
  }

  void addToCart(Product product) {
    _cartQuantities.update(product.id, (value) => value + 1, ifAbsent: () => 1);
    notifyListeners();
  }

  void updateQuantity(Product product, int quantity) {
    if (quantity <= 0) {
      _cartQuantities.remove(product.id);
    } else {
      _cartQuantities[product.id] = quantity;
    }
    notifyListeners();
  }

  void removeFromCart(Product product) {
    _cartQuantities.remove(product.id);
    notifyListeners();
  }

  void clearCart() {
    _cartQuantities.clear();
    notifyListeners();
  }

  void checkout() {
    clearCart();
  }

  static List<Product> _seedProducts() {
    return <Product>[
      const Product(
        id: 'p1',
        name: 'Floral Wrap Dress',
        category: 'Dresses',
        price: 89.00,
        description:
            'A beautifully draped wrap dress in a vibrant floral print, crafted from lightweight georgette for effortless movement and all-day comfort.',
        imageAsset: AppAssets.dress,
        featured: true,
        badge: 'Bestseller',
        subtitle: 'Golden & pink Print',
      ),
      const Product(
        id: 'p2',
        name: 'Sculpted Wool Coat',
        category: 'Outerwear',
        price: 249.00,
        description:
            'A structured statement coat with clean lines and a flattering silhouette, crafted from premium virgin wool for warmth without bulk.',
        imageAsset: AppAssets.overcoat,
        featured: true,
        badge: 'New',
        subtitle: 'Blush Melange',
      ),
      const Product(
        id: 'p3',
        name: 'Satin Mini Dress',
        category: 'Dresses',
        price: 72.00,
        description:
            'A luxurious satin mini dress with a bias-cut silhouette and adjustable spaghetti straps — effortlessly chic for day or night.',
        imageAsset: AppAssets.hero,
        featured: true,
        subtitle: 'Champagne Ivory',
      ),
      const Product(
        id: 'p4',
        name: 'Block Heel Sandal',
        category: 'Footwear',
        price: 65.00,
        description:
            'A polished block-heel sandal with a cushioned insole and an ankle-strap silhouette that keeps you comfortable without sacrificing style.',
        imageAsset: AppAssets.boots,
        featured: true,
        subtitle: 'Nude Suede',
      ),
      const Product(
        id: 'p5',
        name: 'Structured Tote Bag',
        category: 'Accessories',
        price: 110.00,
        description:
            'An architectural tote in smooth vegan leather with gold-tone hardware, generous interior pockets, and a zip-top closure.',
        imageAsset: AppAssets.bag,
        subtitle: 'Onyx Black',
      ),
      const Product(
        id: 'p6',
        name: 'Ribbed Knit Top',
        category: 'Outerwear',
        price: 38.00,
        description:
            'A fitted ribbed-knit top with a scoop neckline and cropped hem — the perfect base layer for any outfit.',
        imageAsset: AppAssets.tee,
        subtitle: 'Soft Mauve',
      ),
      const Product(
        id: 'p7',
        name: 'Chelsea Ankle Boot',
        category: 'Footwear',
        price: 119.00,
        description:
            'A sleek Chelsea boot in polished leather with an almond toe and elastic side panels for an easy, secure fit.',
        imageAsset: AppAssets.boots,
        subtitle: 'Cognac Brown',
      ),
      const Product(
        id: 'p8',
        name: 'Midi Wrap Skirt',
        category: 'Dresses',
        price: 55.00,
        description:
            'A fluid midi wrap skirt with a draped waistband and a gentle flare — pairs beautifully with tucked-in blouses or knitwear.',
        imageAsset: AppAssets.dress,
        subtitle: 'Terracotta',
      ),
    ];
  }
}
