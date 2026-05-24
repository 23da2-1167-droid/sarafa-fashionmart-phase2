import 'package:flutter/material.dart';

import '../models/product.dart';
import '../providers/fashion_store_scope.dart';
import '../utils/constants.dart';
import '../widgets/category_card.dart';
import '../widgets/fashion_navigation_drawer.dart';
import '../widgets/fashion_bottom_nav.dart';
import '../widgets/product_card.dart';

class ProductListingScreen extends StatelessWidget {
  const ProductListingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = FashionStoreScope.of(context);
    final products = store.filteredProducts;

    return Scaffold(
      drawer: const FashionNavigationDrawer(currentRoute: AppRoutes.products),
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          IconButton(
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.cart),
            icon: const Icon(Icons.shopping_bag_outlined),
          ),
        ],
      ),
      bottomNavigationBar: FashionBottomNav(
        currentIndex: 0,
        onDestinationSelected: (index) {
          switch (index) {
            case 1:
              Navigator.of(context).pushReplacementNamed(AppRoutes.cart);
              break;
            case 2:
              Navigator.of(context).pushReplacementNamed(AppRoutes.profile);
              break;
          }
        },
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          const Text(
            'All Collections',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: AppData.categories.length,
              separatorBuilder: (context, index) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final category = AppData.categories[index];
                return CategoryCard(
                  label: category,
                  selected: store.selectedCategory == category,
                  onTap: () => store.selectCategory(category),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          if (products.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 56),
              child: Text(
                'No products in this category.',
                textAlign: TextAlign.center,
              ),
            )
          else
            ...List.generate(products.length, (index) {
              final product = products[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 18),
                child: ProductCard(
                  product: product,
                  horizontal: true,
                  onTap: () => _openDetails(context, product),
                ),
              );
            }),
        ],
      ),
    );
  }

  void _openDetails(BuildContext context, Product product) {
    Navigator.of(context).pushNamed(
      AppRoutes.productDetails,
      arguments: product,
    );
  }
}
