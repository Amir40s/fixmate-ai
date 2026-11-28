class MarketplaceProduct {
  final String id;
  final String name;
  final String subtitle;
  final String price;
  final String imageUrl;
  final String category;
  final String? oldPrice;
  final String description;
  final bool inStock;
  final List<String> images;

  const MarketplaceProduct({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.price,
    required this.imageUrl,
    required this.category,
    this.oldPrice,
    this.description = '',
    this.inStock = true,
    this.images = const [],
  });

  List<String> get galleryImages => images.isEmpty ? [imageUrl] : images;
}
