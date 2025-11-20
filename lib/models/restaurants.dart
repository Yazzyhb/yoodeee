import 'package:yoodee1/models/plats.dart';
class Restaurant {
  final String id;
  final String name;
  final String address;
  final String phone;
  final String imageUrl;
  final String category; // 'traditionnel', 'fastfood', 'coffeeshops'
  final List<Plat> plats;

  Restaurant({
    required this.id,
    required this.name,
    required this.address,
    required this.phone,
    required this.imageUrl,
    required this.category,
    required this.plats,
  });

  // Méthode pour créer un Restaurant à partir d'une Map (sans Firebase)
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
    );
  }

  // Méthode pour convertir en Map (utile pour Firebase plus tard)
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'address': address,
      'phone': phone,
      'imageUrl': imageUrl,
      'category': category,
      'plats': plats.map((plat) => plat.toMap()).toList(),
    };
  }
}