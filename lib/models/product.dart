class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.description,
    required this.imageAsset,
    this.featured = false,
    this.badge,
    this.subtitle,
  });

  final String id;
  final String name;
  final String category;
  final double price;
  final String description;
  final String imageAsset;
  final bool featured;
  final String? badge;
  final String? subtitle;
}
