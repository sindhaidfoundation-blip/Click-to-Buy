class Product {
  const Product({
    required this.id,
    required this.sellerId,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    this.available = true,
  });

  final String id;
  final String sellerId;
  final String title;
  final String description;
  final double price;
  final String imageUrl;
  final String category;
  final bool available;

  factory Product.fromMap(String id, Map<String, dynamic> data) => Product(
        id: id,
        sellerId: data['sellerId'] as String? ?? '',
        title: data['title'] as String? ?? '',
        description: data['description'] as String? ?? '',
        price: (data['price'] as num?)?.toDouble() ?? 0,
        imageUrl: data['imageUrl'] as String? ?? '',
        category: data['category'] as String? ?? 'General',
        available: data['available'] as bool? ?? true,
      );

  Map<String, dynamic> toMap() => {
        'sellerId': sellerId,
        'title': title,
        'description': description,
        'price': price,
        'imageUrl': imageUrl,
        'category': category,
        'available': available,
        'updatedAt': DateTime.now().toUtc().toIso8601String(),
      };
}
