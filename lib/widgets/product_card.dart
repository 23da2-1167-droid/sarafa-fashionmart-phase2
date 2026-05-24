import 'package:flutter/material.dart';

import '../models/product.dart';
import '../utils/constants.dart';
import '../utils/helpers.dart';
import 'fashion_asset_image.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    this.horizontal = false,
  });

  final Product product;
  final VoidCallback onTap;
  final bool horizontal;

  @override
  Widget build(BuildContext context) {
    final Widget image = FashionAssetImage(
      assetPath: product.imageAsset,
      fallbackLabel: product.name,
      height: horizontal ? 112 : 220,
      width: horizontal ? 112 : double.infinity,
      fit: BoxFit.cover,
    );

    final Widget content = horizontal
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(width: 112, height: 112, child: image),
              const SizedBox(width: 16),
              Expanded(child: _ProductCopy(product: product, horizontal: horizontal)),
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              image,
              const SizedBox(height: 14),
              _ProductCopy(product: product, horizontal: horizontal),
            ],
          );

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Container(
          color: AppColors.surface,
          padding: const EdgeInsets.all(0),
          child: content,
        ),
      ),
    );
  }
}

class _ProductCopy extends StatelessWidget {
  const _ProductCopy({required this.product, required this.horizontal});

  final Product product;
  final bool horizontal;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (product.badge != null) ...[
            Text(
              product.badge!.toUpperCase(),
              style: const TextStyle(
                color: AppColors.rose,
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.8,
              ),
            ),
            const SizedBox(height: 8),
          ],
          Text(
            product.name,
            maxLines: horizontal ? 2 : 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.ink,
              fontSize: 18,
              fontWeight: FontWeight.w600,
              height: 1.05,
            ),
          ),
          if (product.subtitle != null) ...[
            const SizedBox(height: 8),
            Text(
              product.subtitle!,
              style: const TextStyle(
                color: AppColors.muted,
                fontSize: 12,
                letterSpacing: 0.4,
              ),
            ),
          ],
          const SizedBox(height: 10),
          Text(
            formatCurrency(product.price),
            style: const TextStyle(
              color: AppColors.rose,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
