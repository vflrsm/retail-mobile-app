class Product {
  final String id;
  final String title;
  final String description;
  final String price;
  final String currencyCode;
  final String imageUrl;
  final String handle;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.currencyCode,
    required this.imageUrl,
    required this.handle,
  });

  factory Product.fromJson(Map<String, dynamic> node) {
    final priceRange = node['priceRange']['minVariantPrice'];
    final images = node['images']['edges'] as List;
    final imageUrl = images.isNotEmpty ? images[0]['node']['url'] as String : '';

    return Product(
      id: node['id'] as String,
      title: node['title'] as String,
      description: node['description'] as String? ?? '',
      price: priceRange['amount'] as String,
      currencyCode: priceRange['currencyCode'] as String,
      imageUrl: imageUrl,
      handle: node['handle'] as String,
    );
  }
}
