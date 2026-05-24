import 'package:flutter/material.dart';

import '../models/product.dart';
import '../providers/fashion_store.dart';
import '../providers/fashion_store_scope.dart';
import '../utils/constants.dart';
import '../utils/helpers.dart';
import '../widgets/custom_button.dart';
import '../widgets/fashion_asset_image.dart';
import '../widgets/fashion_navigation_drawer.dart';
import 'info_screen.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key, required this.product});

  final Product product;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  String _selectedSize = 'IT 48';

  @override
  Widget build(BuildContext context) {
    final store = FashionStoreScope.of(context);
    final product = widget.product;
    final details = _detailImagesFor(product);
    final relatedProducts = _relatedProducts(store, product);

    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: const FashionNavigationDrawer(
        currentRoute: AppRoutes.productDetails,
      ),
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
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.cart),
            icon: const Icon(Icons.shopping_bag_outlined),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(0, 0, 0, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ProductHero(product: product),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 22, 18, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'THE CRAFTSMANSHIP',
                    style: TextStyle(
                      color: AppColors.gold,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 3.4,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    product.description,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.74,
                      color: AppColors.muted,
                    ),
                  ),
                  const SizedBox(height: 26),
                  Row(
                    children: [
                      Expanded(
                        child: FashionAssetImage(
                          assetPath: details[0],
                          fallbackLabel: 'Detail',
                          height: 138,
                          width: double.infinity,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: FashionAssetImage(
                          assetPath: details[1],
                          fallbackLabel: 'Detail',
                          height: 138,
                          width: double.infinity,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  const Text(
                    'SPECIFICATIONS',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 3.4,
                    ),
                  ),
                  const SizedBox(height: 14),
                  const _SpecRow(label: 'Material', value: '100% Virgin Wool'),
                  const _SpecRow(label: 'Lining', value: 'Cupro Twill'),
                  const _SpecRow(label: 'Origin', value: 'Handmade in Italy'),
                  const _SpecRow(label: 'Fit', value: 'Relaxed Architectural'),
                  const SizedBox(height: 22),
                  Container(
                    width: double.infinity,
                    color: AppColors.surfaceContainerLowest,
                    padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'REFERENCE: ${product.id.toUpperCase()}',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 2.2,
                                color: AppColors.muted,
                              ),
                            ),
                            Text(
                              formatCurrency(product.price),
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                                color: AppColors.gold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'SELECT SIZE',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 3,
                              ),
                            ),
                            GestureDetector(
                              onTap: () => Navigator.of(context).pushNamed(
                                AppRoutes.info,
                                arguments: const InfoScreenArgs(
                                  title: 'Size Guide',
                                  body:
                                      'The size guide is part of this local demo. The selected sizes and fit information are curated to mirror the editorial reference.',
                                ),
                              ),
                              child: const Text(
                                'SIZE GUIDE',
                                style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 2,
                                  color: AppColors.muted,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: ['IT 46', 'IT 48', 'IT 50', 'IT 52'].map((
                            size,
                          ) {
                            final selected = _selectedSize == size;
                            return GestureDetector(
                              onTap: () => setState(() => _selectedSize = size),
                              child: Container(
                                width: 52,
                                height: 42,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: selected
                                      ? AppColors.ink
                                      : AppColors.background,
                                  border: Border.all(
                                    color: AppColors.surfaceContainerHigh,
                                  ),
                                ),
                                child: Text(
                                  size,
                                  style: TextStyle(
                                    color: selected
                                        ? Colors.white
                                        : AppColors.ink,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 18),
                        FashionButton(
                          label: 'ADD TO CART',
                          onPressed: () {
                            store.addToCart(product);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${product.name} added to cart'),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 12),
                        FashionButton(
                          label: 'ADD TO WISHLIST',
                          variant: FashionButtonVariant.secondary,
                          onPressed: () => Navigator.of(context).pushNamed(
                            AppRoutes.info,
                            arguments: const InfoScreenArgs(
                              title: 'Wishlist',
                              body:
                                  'Wishlist support is represented by a dedicated info route in this local demo implementation.',
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        const _ShippingLine(
                          icon: Icons.local_shipping_outlined,
                          label: 'Complimentary Express Shipping',
                        ),
                        const SizedBox(height: 10),
                        const _ShippingLine(
                          icon: Icons.assignment_return_outlined,
                          label: '14-day Extended Returns',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 54),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Expanded(
                        child: Text(
                          'Complete the\nLook',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w400,
                            fontStyle: FontStyle.italic,
                            color: AppColors.ink,
                            height: 1.0,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () =>
                            Navigator.of(context).pushNamed(AppRoutes.products),
                        child: const Text(
                          'EXPLORE\nMORE',
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            fontSize: 9,
                            letterSpacing: 2.5,
                            fontWeight: FontWeight.w800,
                            color: AppColors.ink,
                            height: 1.2,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                ],
              ),
            ),
            SizedBox(
              height: 235,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final related = relatedProducts[index];
                  return SizedBox(
                    width: index == 0 ? 180 : 150,
                    child: _RelatedProductCard(
                      product: related,
                      compact: index != 0,
                      onTap: () => Navigator.of(context).pushReplacementNamed(
                        AppRoutes.productDetails,
                        arguments: related,
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) => const SizedBox(width: 14),
                itemCount: relatedProducts.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

List<String> _detailImagesFor(Product product) {
  if (product.imageAsset == AppAssets.overcoat) {
    return <String>[AppAssets.overcoat, AppAssets.dress];
  }

  if (product.imageAsset == AppAssets.bag) {
    return <String>[AppAssets.bag, AppAssets.overcoat];
  }

  return <String>[product.imageAsset, AppAssets.hero];
}

List<Product> _relatedProducts(FashionStoreState store, Product product) {
  final products = store.products
      .where((item) => item.id != product.id)
      .toList(growable: false);
  if (products.isEmpty) {
    return <Product>[product];
  }

  final startIndex = store.products.indexOf(product);
  final related = <Product>[];

  for (var offset = 1; offset <= 3 && related.length < 3; offset++) {
    final candidate =
        store.products[(startIndex + offset) % store.products.length];
    if (candidate.id != product.id) {
      related.add(candidate);
    }
  }

  return related.isEmpty ? products.take(3).toList(growable: false) : related;
}

class _ProductHero extends StatelessWidget {
  const _ProductHero({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        FashionAssetImage(
          assetPath: product.imageAsset,
          fallbackLabel: product.name,
          height: 372,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        Positioned.fill(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0x12000000), Color(0xBB000000)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ),
        Positioned(
          left: 16,
          right: 16,
          top: 18,
          child: Align(
            alignment: Alignment.topLeft,
            child: Container(
              color: AppColors.ink,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              child: Text(
                (product.badge ?? 'NEW ARRIVALS').toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 2.2,
                ),
              ),
            ),
          ),
        ),
        Positioned(
          left: 16,
          right: 16,
          bottom: 18,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                product.name,
                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                  height: 0.92,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                product.subtitle ?? 'Limited Edition',
                style: const TextStyle(
                  color: AppColors.muted,
                  fontSize: 11,
                  letterSpacing: 2.4,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RelatedProductCard extends StatelessWidget {
  const _RelatedProductCard({
    required this.product,
    required this.onTap,
    this.compact = false,
  });

  final Product product;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: FashionAssetImage(
              assetPath: product.imageAsset,
              fallbackLabel: product.name,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            product.category.toUpperCase(),
            style: const TextStyle(
              fontSize: 9,
              letterSpacing: 2.2,
              color: AppColors.muted,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            product.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              height: 1.05,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            formatCurrency(product.price),
            style: TextStyle(
              color: AppColors.gold,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _SpecRow extends StatelessWidget {
  const _SpecRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 13, color: AppColors.muted),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 13, color: AppColors.ink),
          ),
        ],
      ),
    );
  }
}

class _ShippingLine extends StatelessWidget {
  const _ShippingLine({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.muted),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontSize: 12, color: AppColors.muted),
          ),
        ),
      ],
    );
  }
}
