import 'package:flutter/material.dart';

import '../models/cart_item.dart';
import '../providers/fashion_store_scope.dart';
import '../utils/constants.dart';
import '../utils/helpers.dart';
import '../widgets/custom_button.dart';
import '../widgets/fashion_asset_image.dart';
import '../widgets/fashion_bottom_nav.dart';
import '../widgets/fashion_navigation_drawer.dart';
import '../widgets/quantity_selector.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = FashionStoreScope.of(context);
    final items = store.cartItems;

    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: const FashionNavigationDrawer(currentRoute: AppRoutes.cart),
      appBar: AppBar(
        backgroundColor: AppColors.background.withValues(alpha: 0.96),
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'ELITE',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
          ),
        ),
        leading: Builder(
          builder: (context) => IconButton(
            onPressed: () => Scaffold.of(context).openDrawer(),
            icon: const Icon(Icons.menu),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () =>
                Navigator.of(context).pushNamed(AppRoutes.checkout),
            icon: const Icon(
              Icons.shopping_bag_outlined,
              color: AppColors.rose,
            ),
          ),
        ],
      ),
      bottomNavigationBar: FashionBottomNav(
        currentIndex: 1,
        onDestinationSelected: (index) {
          switch (index) {
            case 0:
              Navigator.of(context).pushReplacementNamed(AppRoutes.home);
              break;
            case 2:
              Navigator.of(context).pushReplacementNamed(AppRoutes.profile);
              break;
          }
        },
      ),
      body: items.isEmpty
          ? _EmptyCart(
              onContinue: () => Navigator.of(context).pushNamed(AppRoutes.home),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 24),
              children: [
                const Text(
                  'YOUR BAG',
                  style: TextStyle(
                    color: AppColors.rose,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 3.4,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Shopping Bag',
                  style: TextStyle(
                    fontSize: 46,
                    fontWeight: FontWeight.w400,
                    height: 0.92,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Your favourite pieces, ready to be yours.',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.muted,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 24),
                ...items.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 26),
                    child: _CartItemCard(item: item),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'END OF SELECTION',
                  style: TextStyle(
                    color: Color(0xFFB5B0A7),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 3.4,
                  ),
                ),
                const SizedBox(height: 26),
                Container(
                  width: double.infinity,
                  color: AppColors.surfaceContainerLow,
                  padding: const EdgeInsets.fromLTRB(22, 26, 22, 22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Summary',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w400,
                          color: AppColors.ink,
                          height: 1.0,
                        ),
                      ),
                      const SizedBox(height: 22),
                      _SummaryRow(
                        label: 'Subtotal',
                        value: formatCurrency(store.cartSubtotal),
                      ),
                      const SizedBox(height: 14),
                      const _SummaryRow(
                        label: 'Shipping',
                        value: 'Complimentary',
                      ),
                      const SizedBox(height: 14),
                      _SummaryRow(
                        label: 'Tax',
                        value: formatCurrency(store.cartTax),
                      ),
                      const SizedBox(height: 18),
                      Container(
                        height: 1,
                        color: AppColors.ink.withValues(alpha: 0.08),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text(
                            'Total',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: AppColors.ink,
                            ),
                          ),
                          const Spacer(),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                formatCurrency(store.cartTotal),
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.ink,
                                  height: 1.0,
                                ),
                              ),
                              const SizedBox(height: 2),
                              const Text(
                                'VAT INCLUDED',
                                style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFFB5B0A7),
                                  letterSpacing: 1.6,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      FashionButton(
                        label: 'PROCEED TO CHECKOUT',
                        onPressed: () =>
                            Navigator.of(context).pushNamed(AppRoutes.checkout),
                      ),
                      const SizedBox(height: 12),
                      FashionButton(
                        label: 'CONTINUE BROWSING',
                        variant: FashionButtonVariant.secondary,
                        onPressed: () =>
                            Navigator.of(context).pushNamed(AppRoutes.home),
                      ),
                      const SizedBox(height: 18),
                      const Row(
                        children: [
                          Icon(
                            Icons.verified_outlined,
                            size: 16,
                            color: AppColors.muted,
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'SECURE CHECKOUT · ELITE FASHIONMART',
                              style: TextStyle(
                                fontSize: 10,
                                letterSpacing: 1.1,
                                color: AppColors.muted,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart({required this.onContinue});

  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Your cart is empty.',
              style: TextStyle(fontSize: 18, color: AppColors.ink),
            ),
            const SizedBox(height: 18),
            FashionButton(label: 'Continue Browsing', onPressed: onContinue),
          ],
        ),
      ),
    );
  }
}

class _CartItemCard extends StatelessWidget {
  const _CartItemCard({required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    final store = FashionStoreScope.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FashionAssetImage(
          assetPath: item.product.imageAsset,
          fallbackLabel: item.product.name,
          height: 280,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        const SizedBox(height: 18),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.product.name,
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w400,
                      color: AppColors.ink,
                      height: 1.0,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item.product.subtitle?.toUpperCase() ??
                        item.product.category.toUpperCase(),
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Text(
              formatCurrency(item.product.price),
              style: const TextStyle(
                color: AppColors.rose,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            QuantitySelector(
              quantity: item.quantity,
              onIncrement: () =>
                  store.updateQuantity(item.product, item.quantity + 1),
              onDecrement: () =>
                  store.updateQuantity(item.product, item.quantity - 1),
            ),
            TextButton(
              onPressed: () => store.removeFromCart(item.product),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.muted,
                padding: const EdgeInsets.symmetric(horizontal: 0),
              ),
              child: const Text(
                '× REMOVE',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.4,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.8,
            color: AppColors.muted,
          ),
        ),
        Text(value, style: const TextStyle(fontSize: 13, color: AppColors.ink)),
      ],
    );
  }
}
