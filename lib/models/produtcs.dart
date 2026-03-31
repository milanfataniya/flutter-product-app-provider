class ProductModel {
  final String title;
  final String description;
  final String category;
  final double price;
  final List<String> images;
  final String thumbnail;

  ProductModel({
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.images,
    required this.thumbnail,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      images: List<String>.from(json['images'] ?? []),
      thumbnail: json['thumbnail'] ?? '',
    );
  }
}
