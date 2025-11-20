class Plat {
  final String id;
  final String name;
  final String description;
  final double originalPrice;
  final double? discountedPrice;
  final int? discountPercentage;
  final String imageUrl;

  Plat({
    required this.id,
    required this.name,
    required this.description,
    required this.originalPrice,
    this.discountedPrice,
    this.discountPercentage,
    required this.imageUrl,
  });

  // Méthode pour créer un Plat à partir de Map
  factory Plat.fromMap(Map<String, dynamic> data) {
    return Plat(
      id: data['id'] ?? '',
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      originalPrice: (data['originalPrice'] ?? 0).toDouble(),
      discountedPrice: data['discountedPrice']?.toDouble(),
      discountPercentage: data['discountPercentage'],
      imageUrl: data['imageUrl'] ?? '',
    );
  }

  // Méthode pour convertir en Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'originalPrice': originalPrice,
      'discountedPrice': discountedPrice,
      'discountPercentage': discountPercentage,
      'imageUrl': imageUrl,
    };
  }
}