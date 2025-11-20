
import 'package:yoodee1/models/plats.dart';
import 'package:yoodee1/models/restaurants.dart';

class RestaurantService {
  // Données mockées basées sur vos captures d'écran
  List<Restaurant> _getMockRestaurants() {
    return [
      Restaurant(
        id: 'le_tajine',
        name: 'Le Tajine',
        address: 'Mustapha ali koudja, El Biar',
        phone: '+213 56174 80 55',
        imageUrl: 'assets/restaurants/le_tajine.jpg',
        category: 'traditionnel',
        plats: [
          Plat(
            id: '1',
            name: 'Couscous royal',
            description: 'Un délicieux couscous traditionnel',
            originalPrice: 1000,
            discountedPrice: 900,
            discountPercentage: 10,
            imageUrl: 'assets/plats/couscous.jpg',
          ),
          Plat(
            id: '2',
            name: 'Tajine poulet légumes',
            description: 'Tajine savoureux au poulet et légumes',
            originalPrice: 1200,
            discountedPrice: 1080,
            discountPercentage: 10,
            imageUrl: 'assets/plats/tajine_poulet.jpg',
          ),
        ],
      ),
      Restaurant(
        id: 'el_walima',
        name: 'El walima',
        address: '22, rue Ahmed Zabana, Alger Centre',
        phone: '+213 549049664',
        imageUrl: 'assets/restaurants/el_walima.jpg',
        category: 'traditionnel',
        plats: [
          Plat(
            id: '3',
            name: 'Couscous viande',
            description: 'Couscous avec viande tendre',
            originalPrice: 1500,
            discountedPrice: 1350,
            discountPercentage: 10,
            imageUrl: 'assets/plats/couscous_viande.jpg',
          ),
        ],
      ),
      Restaurant(
        id: 'dar_el_soltane',
        name: 'Dar el soltane',
        address: 'Casbah, Alger centre',
        phone: '+213 6257 47 61',
        imageUrl: 'assets/restaurants/dar_el_soltane.jpg',
        category: 'traditionnel',
        plats: [],
      ),
      Restaurant(
        id: 'el_maida', 
        name: 'El maida',
        address: 'Ben Aknoun, Alger',
        phone: '+213 540049664',
        imageUrl: 'assets/restaurants/el_maida.jpg',
        category: 'traditionnel',
        plats: [],
      ),
    ];
  }

  // Récupère les restaurants par catégorie
  Future<List<Restaurant>> getRestaurantsByCategory(String category) async {
    // Simule un délai de chargement (comme un vrai appel réseau)
    await Future.delayed(Duration(milliseconds: 500));
    
    final restaurants = _getMockRestaurants();
    return restaurants
        .where((restaurant) => restaurant.category == category)
        .toList();
  }

  // Récupère un restaurant par son ID
  Future<Restaurant?> getRestaurantById(String restaurantId) async {
    // Simule un délai de chargement
    await Future.delayed(Duration(milliseconds: 300));
    
    final restaurants = _getMockRestaurants();
    try {
      return restaurants.firstWhere((restaurant) => restaurant.id == restaurantId);
    } catch (e) {
      return null;
    }
  }
}