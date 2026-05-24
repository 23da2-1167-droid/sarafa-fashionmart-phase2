import 'package:flutter/material.dart';

import '../models/product.dart';
import '../providers/fashion_store.dart';
import '../providers/fashion_store_scope.dart';
import '../utils/constants.dart';
import '../utils/helpers.dart';
import '../widgets/category_card.dart';
import '../widgets/fashion_asset_image.dart';
import '../widgets/fashion_bottom_nav.dart';
import '../widgets/fashion_navigation_drawer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = FashionStoreScope.of(context);
    final curatedProducts = _curatedProducts(store);

    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: const FashionNavigationDrawer(currentRoute: AppRoutes.home),
      appBar: AppBar(
        backgroundColor: AppColors.background.withValues(alpha: 0.94),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: const _BrandTitle(),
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
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        physics: const BouncingScrollPhysics(),
        children: [
          _EditorialHero(
            onExplore: () =>
                Navigator.of(context).pushNamed(AppRoutes.products),
          ),
          const SizedBox(height: 28),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'New Arrivals',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w400,
                  fontStyle: FontStyle.italic,
                  color: AppColors.ink,
                ),
              ),
              Text(
                'SCROLL TO DISCOVER',
                style: TextStyle(
                  fontSize: 9,
                  letterSpacing: 2.4,
                  color: AppColors.muted,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 34,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                final category = AppData.categories[index];
                return CategoryCard(
                  label: category,
                  selected: store.selectedCategory == category,
                  onTap: () => store.selectCategory(category),
                );
              },
              separatorBuilder: (context, index) => const SizedBox(width: 10),
              itemCount: AppData.categories.length,
            ),
          ),
          const SizedBox(height: 18),
          if (curatedProducts.isNotEmpty)
            _EditorialProductCard(
              product: curatedProducts.first,
              large: true,
              onTap: () => Navigator.of(context).pushNamed(
                AppRoutes.productDetails,
                arguments: curatedProducts.first,
              ),
            ),
          if (curatedProducts.length > 2) ...[
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: _EditorialProductCard(
                    product: curatedProducts[1],
                    onTap: () => Navigator.of(context).pushNamed(
                      AppRoutes.productDetails,
                      arguments: curatedProducts[1],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _EditorialProductCard(
                    product: curatedProducts[2],
                    onTap: () => Navigator.of(context).pushNamed(
                      AppRoutes.productDetails,
                      arguments: curatedProducts[2],
                    ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 26),
          _FeatureStoryBlock(
            onTap: () => Navigator.of(context).pushNamed(AppRoutes.products),
          ),
          if (curatedProducts.length > 4) ...[
            const SizedBox(height: 26),
            Row(
              children: [
                Expanded(
                  child: _EditorialProductCard(
                    product: curatedProducts[3],
                    onTap: () => Navigator.of(context).pushNamed(
                      AppRoutes.productDetails,
                      arguments: curatedProducts[3],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _EditorialProductCard(
                    product: curatedProducts[4],
                    onTap: () => Navigator.of(context).pushNamed(
                      AppRoutes.productDetails,
                      arguments: curatedProducts[4],
                    ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 34),
          const _NewsletterSection(),
        ],
      ),
    );
  }
}

List<Product> _curatedProducts(FashionStoreState store) {
  final productById = <String, Product>{
    for (final product in store.products) product.id: product,
  };

  final orderedIds = <String>['p1', 'p5', 'p3', 'p4', 'p6', 'p2', 'p7', 'p8'];
  final orderedProducts = <Product>[];

  for (final id in orderedIds) {
    final product = productById[id];
    if (product == null) continue;

    if (store.selectedCategory != AppData.categories.first &&
        product.category != store.selectedCategory) {
      continue;
    }

    orderedProducts.add(product);
  }

  return orderedProducts.isEmpty ? store.filteredProducts : orderedProducts;
}

class _BrandTitle extends StatelessWidget {
  const _BrandTitle();

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'ELITE',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: 4,
            color: AppColors.ink,
            height: 1.1,
          ),
        ),
        Text(
          'FASHIONMART',
          style: TextStyle(
            fontSize: 7,
            fontWeight: FontWeight.w600,
            letterSpacing: 3,
            color: AppColors.rose,
            height: 1.2,
          ),
        ),
      ],
    );
  }
}

class _EditorialHero extends StatelessWidget {
  const _EditorialHero({required this.onExplore});

  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const FashionAssetImage(
          assetPath: AppAssets.hero,
          fallbackLabel: 'The New Season Collection',
          height: 430,
          width: double.infinity,
          borderRadius: 0,
        ),
        Positioned.fill(
          child: Container(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 22),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0x12000000), Color(0xCC000000)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'New Season\nCollection',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 38,
                      fontWeight: FontWeight.w300,
                      fontStyle: FontStyle.italic,
                      height: 1.05,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'SPRING — SUMMER 2025',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 2.8,
                    ),
                  ),
                  const SizedBox(height: 18),
                  _HeroButton(label: 'SHOP NOW', onTap: onExplore),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _EditorialProductCard extends StatelessWidget {
  const _EditorialProductCard({
    required this.product,
    required this.onTap,
    this.large = false,
  });

  final Product product;
  final VoidCallback onTap;
  final bool large;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              AspectRatio(
                aspectRatio: large ? 0.85 : 0.78,
                child: FashionAssetImage(
                  assetPath: product.imageAsset,
                  fallbackLabel: product.name,
                  fit: BoxFit.cover,
                ),
              ),
              if (product.badge != null)
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    color: AppColors.rose,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    child: Text(
                      product.badge!.toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.4,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            product.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: AppColors.ink,
              fontSize: large ? 17 : 16,
              fontWeight: FontWeight.w500,
              height: 1.05,
            ),
          ),
          if (product.subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              product.subtitle!,
              style: const TextStyle(
                color: AppColors.muted,
                fontSize: 11,
                height: 1.3,
              ),
            ),
          ],
          const SizedBox(height: 6),
          Text(
            formatCurrency(product.price),
            style: const TextStyle(
              color: AppColors.rose,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureStoryBlock extends StatelessWidget {
  const _FeatureStoryBlock({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: const Row(
        children: [
          Expanded(
            flex: 5,
            child: FashionAssetImage(
              assetPath: AppAssets.dress,
              fallbackLabel: 'The Floral Edit',
              height: 200,
              width: double.infinity,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            flex: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'FEATURED',
                  style: TextStyle(
                    color: AppColors.rose,
                    fontSize: 10,
                    letterSpacing: 3,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'The\nFloral\nEdit',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w300,
                    fontStyle: FontStyle.italic,
                    height: 1.05,
                    color: AppColors.ink,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Feminine prints and flowing silhouettes for the modern woman.',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.6,
                    color: AppColors.muted,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'SHOP THE EDIT',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2.5,
                    color: AppColors.rose,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NewsletterSection extends StatelessWidget {
  const _NewsletterSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.surfaceContainerLow,
      padding: const EdgeInsets.fromLTRB(18, 30, 18, 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'Join Our Style Circle',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w300,
              fontStyle: FontStyle.italic,
              color: AppColors.ink,
              height: 1.02,
            ),
          ),
          const SizedBox(height: 12),
          const SizedBox(
            width: 280,
            child: Text(
              'BE THE FIRST TO KNOW ABOUT NEW COLLECTIONS, EXCLUSIVE OFFERS & STYLE INSPIRATION',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: AppColors.muted,
                letterSpacing: 1.2,
                height: 1.6,
              ),
            ),
          ),
          const SizedBox(height: 28),
          TextFormField(
            textAlign: TextAlign.center,
            decoration: const InputDecoration(
              hintText: 'Your Email Address',
              hintStyle: TextStyle(color: Color(0xFFBDB0B7)),
              border: UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0x22A8A39A)),
              ),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0x22A8A39A)),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: AppColors.rose),
              ),
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'SUBSCRIBE',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 4,
              color: AppColors.rose,
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroButton extends StatelessWidget {
  const _HeroButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.rose,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 3,
            ),
          ),
        ),
      ),
    );
  }
}
