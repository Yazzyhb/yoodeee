
import 'package:yoodee1/models/plats.dart';
import 'package:yoodee1/models/restaurants.dart';
class RestaurantService { // ← AJOUTEZ CETTE LIGNE
List<Restaurant> _getMockRestaurants() {
    return [
      // ========== RESTAURANTS TRADITIONNELS ==========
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

      // ========== COFFEE SHOPS ==========
      Restaurant(
        id: 'the_heaven',
        name: 'The Heaven',
        address: 'Place Didouche Mourad - Alger',
        phone: '+213 54-90-49-724',
        imageUrl: 'assets/restaurants/the_heaven.jpg',
        category: 'coffeeshops',
        plats: [],
      ),
      Restaurant(
        id: 'kahwa_wa_kitab',
        name: 'Kahwa wa Kitab',
        address: '18 rue cinta, Hydra - Alger',
        phone: '+213 54-90-49-724',
        imageUrl: 'assets/restaurants/kahwa_wa_kitab.jpg',
        category: 'coffeeshops',
        plats: [],
      ),
      Restaurant(
        id: 'librosia',
        name: 'Librosia',
        address: 'Rue Sfindja, El Biar - Alger',
        phone: '+213 54-90-49-724',
        imageUrl: 'assets/restaurants/librosia.jpg',
        category: 'coffeeshops',
        plats: [],
      ),
      Restaurant(
        id: 'laurel_cafe',
        name: 'Laurel Café',
        address: 'Rue Didouche Mourad - Alger',
        phone: '+213 54-90-49-724',
        imageUrl: 'assets/restaurants/laurel_cafe.jpg',
        category: 'coffeeshops',
        plats: [],
      ),

      // ========== FAST FOOD ==========
      Restaurant(
        id: 'burger_house',
        name: 'Burger House',
        address: 'Cité 40 logements BI 3C local 7, Babezzouar',
        phone: '+213 54-90-49-724',
        imageUrl: 'assets/restaurants/burger_house.jpg',
        category: 'fastfood',
        plats: [],
      ),
      Restaurant(
        id: 'eat_club',
        name: 'EAT CLUB',
        address: '15, rue Abane Ramdane, Alger centre',
        phone: '+215 655 45 45 61',
        imageUrl: 'assets/restaurants/eat_club.jpg',
        category: 'fastfood',
        plats: [],
      ),
      Restaurant(
        id: 'taccozza',
        name: 'Taccozza',
        address: 'Garidi, Kouba',
        phone: '+215 561 74 88 89',
        imageUrl: 'assets/restaurants/taccozza.jpg',
        category: 'fastfood',
        plats: [],
      ),
      Restaurant(
        id: 'two_guys',
        name: 'Two guys',
        address: '17, Rue Didouche Mourad, Alger Centre',
        phone: '+213 54-90-49-724',
        imageUrl: 'assets/restaurants/two_guys.jpg',
        category: 'fastfood',
        plats: [],
      ),

      // ========== RESTAURANTS ==========
      Restaurant(
        id: 'alfredo_trattoria',
        name: 'Alfredo trattoria',
        address: 'Rue KHODJAT EL DIELD, Bir Mourad Rais',
        phone: '+213 55123698',
        imageUrl: 'assets/restaurants/alfredo_trattoria.jpg',
        category: 'restau',
        plats: [],
      ),
      Restaurant(
        id: 'beef_cote',
        name: 'Beef Côte',
        address: '7 Bd du 11 Decembre 1960, El Biar',
        phone: '+213 554 22 245',
        imageUrl: 'assets/restaurants/beef_cote.jpg',
        category: 'restau',
        plats: [],
      ),
      Restaurant(
        id: 'le_bardo',
        name: 'Le bardo',
        address: '135 Rue Didouche Mourad, Sidi M\'Hamed',
        phone: '+213 77182325',
        imageUrl: 'assets/restaurants/le_bardo.jpg',
        category: 'restau',
        plats: [],
      ),
      Restaurant(
        id: 'new_town',
        name: 'New town',
        address: 'Rue Mohamed Khider, Zéralda',
        phone: '+213 667985641',
        imageUrl: 'assets/restaurants/new_town.jpg',
        category: 'restau',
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