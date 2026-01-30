class MenuModel {
  final int id;
  final String name;
  final String imageUrl;
  final int price;
  final String description;
  final String category;
  final bool isRecommended;

  MenuModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.description,
    required this.category,
    required this.isRecommended,
  });

  /// FACTORY METHOD untuk parsing dari JSON
  factory MenuModel.fromJson(Map<String, dynamic> json) {
    return MenuModel(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      imageUrl: json['image_url'] as String? ?? '',
      price: json['price'] as int? ?? 0,
      description: json['description'] as String? ?? '',
      category: json['category'] as String? ?? 'Lainnya',
      isRecommended: json['is_recommended'] as bool? ?? false,
    );
  }

  /// Untuk debugging
  @override
  String toString() {
    return 'MenuModel(id: $id, name: $name, category: $category, price: $price)';
  }
}
