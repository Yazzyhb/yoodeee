import 'plats.dart';

class Restaurant {
  final String id;
  final String name;
  final String address;
  final String phone;
  final String imageUrl;
  final String category;
  final List<Plat> plats;
  final double rating;
  final String description;

  Restaurant({
    required this.id,
    required this.name,
    required this.address,
    required this.phone,
    required this.imageUrl,
    required this.category,
    required this.plats,
    this.rating = 4.0,
    this.description = "",
  });

  factory Restaurant.fromMap(Map<String, dynamic> data, String id) {
    return Restaurant(
      id: id,
      name: data['name'] ?? '',
      address: data['address'] ?? '',
      phone: data['phone'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      category: data['category'] ?? '',
      plats: (data['plats'] as List? ?? []).map((platData) {
        return Plat.fromMap(platData);
      }).toList(),
      rating: data['rating'] ?? 4.0,
      description: data['description'] ?? "",
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'address': address,
      'phone': phone,
      'imageUrl': imageUrl,
      'category': category,
      'plats': plats.map((plat) => plat.toMap()).toList(),
      'rating': rating,
      'description': description,
    };
  }
}
