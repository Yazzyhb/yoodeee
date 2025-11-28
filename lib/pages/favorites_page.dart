import 'package:flutter/material.dart';
import '../utils/constants.dart';
//import 'restaurant_detail_page.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  // Restaurants algériens avec les mêmes images - maintenant mutable
  List<Map<String, dynamic>> favoriteRestaurants = [
    {
      'id': 1,
      'name': 'Pizza El Bahdja',
      'category': 'Italien & Algérien',
      'image': 'assets/images/pizzaD.jpg',
      'rating': 4.5,
      'distance': '0.8 km',
      'price': '€€',
      'isOpen': true,
      'address': 'Rue Didouche Mourad, Alger Centre',
      'phone': '023 45 67 89',
      'description': 'Pizzeria algéro-italienne avec des recettes fusion unique. Nos pizzas sont préparées avec des ingrédients locaux frais.',
      'openingHours': '11h00 - 23h00',
    },
    {
      'id': 2,
      'name': 'Burger El Djazair',
      'category': 'Fast Food Algérien',
      'image': 'assets/images/burger.jpg',
      'rating': 4.2,
      'distance': '1.2 km',
      'price': '€',
      'isOpen': true,
      'address': 'Rue Larbi Ben M\'hidi, Alger',
      'phone': '023 56 78 90',
      'description': 'Burgers gourmets avec une touche algérienne. Viandes halal et pains traditionnels.',
      'openingHours': '11h30 - 22h30',
    },
    {
      'id': 3,
      'name': 'Sushi Alger',
      'category': 'Japonais',
      'image': 'assets/images/sushi.jpeg',
      'rating': 4.8,
      'distance': '2.1 km',
      'price': '€€€',
      'isOpen': false,
      'address': 'Avenue Pasteur, Alger',
      'phone': '023 67 89 01',
      'description': 'Restaurant japonais avec poissons frais de la Méditerranée. Ambiance zen et service raffiné.',
      'openingHours': '12h00 - 14h30, 19h00 - 23h00',
    },
    {
      'id': 4,
      'name': 'Café El Moustach',
      'category': 'Café Algérien',
      'image': 'assets/images/cafe.webp',
      'rating': 4.3,
      'distance': '0.5 km',
      'price': '€',
      'isOpen': true,
      'address': 'Rue Ben M\'hidi, Alger Centre',
      'phone': '023 78 90 12',
      'description': 'Café traditionnel algérien avec pâtisseries orientales et ambiance chaleureuse. Parfait pour le thé à la menthe.',
      'openingHours': '07h00 - 20h00',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Mes Favoris',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {
              // Recherche dans les favoris
            },
          ),
        ],
      ),
      body: favoriteRestaurants.isEmpty
          ? _buildEmptyState()
          : _buildFavoritesList(),
    );
  }

  // ==================== ÉTAT VIDE ====================
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 20),
          Text(
            'Aucun favori',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Ajoutez des restaurants à vos favoris\npour les retrouver facilement',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {
              // Naviguer vers la page d'accueil
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            child: const Text('Découvrir des restaurants'),
          ),
        ],
      ),
    );
  }

  // ==================== LISTE DES FAVORIS ====================
  Widget _buildFavoritesList() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${favoriteRestaurants.length} restaurant${favoriteRestaurants.length > 1 ? 's' : ''} favori${favoriteRestaurants.length > 1 ? 's' : ''}',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: favoriteRestaurants.length,
              itemBuilder: (context, index) {
                final restaurant = favoriteRestaurants[index];
                return _buildFavoriteCard(restaurant, context);
              },
            ),
          ),
        ],
      ),
    );
  }

  // ==================== CARTE FAVORI ====================
  Widget _buildFavoriteCard(Map<String, dynamic> restaurant, BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Image du restaurant
          Stack(
            children: [
              Container(
                height: 160,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  image: DecorationImage(
                    image: AssetImage(restaurant['image']),
                    fit: BoxFit.cover,
                    colorFilter: restaurant['isOpen'] 
                      ? null 
                      : ColorFilter.mode(
                          Colors.grey.withOpacity(0.6),
                          BlendMode.saturation,
                        ),
                  ),
                ),
                child: restaurant['isOpen'] 
                  ? null 
                  : Container(
                      color: Colors.black.withOpacity(0.3),
                      child: const Center(
                        child: Text(
                          'FERMÉ',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
              ),
              
              // Bouton favori
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.favorite,
                    color: Colors.red,
                    size: 24,
                  ),
                ),
              ),
              
              // Overlay de statut
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: restaurant['isOpen'] ? Colors.green : Colors.red,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    restaurant['isOpen'] ? 'OUVERT' : 'FERMÉ',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              // Overlay de gradient en bas de l'image
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withOpacity(0.6),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          
          // Contenu de la carte
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        restaurant['name'],
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        restaurant['category'],
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          // Note
                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 18,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                restaurant['rating'].toString(),
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: 20),
                          // Distance
                          Row(
                            children: [
                              const Icon(
                                Icons.location_on_outlined,
                                color: Colors.grey,
                                size: 18,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                restaurant['distance'],
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: 20),
                          // Prix
                          Text(
                            restaurant['price'],
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                // Bouton d'action
                Column(
                  children: [
                    IconButton(
                      onPressed: () {
                        _showRemoveDialog(context, restaurant);
                      },
                      icon: const Icon(
                        Icons.delete_outline,
                        color: Colors.grey,
                        size: 24,
                      ),
                    ),
                    const SizedBox(height: 4),
                    ElevatedButton(
                      onPressed: restaurant['isOpen'] ? () {
                        // Naviguer vers la page de détails du restaurant
                       // Navigator.push(
                        //  context,
                          //MaterialPageRoute(
                          //  builder: (context) => RestaurantDetailPage(restaurant: restaurant),
                          //),
                       // );
                        ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Restaurant Details page pas encore implémentée")),);
                      } : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Voir',
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== DIALOGUE SUPPRESSION ====================
  void _showRemoveDialog(BuildContext context, Map<String, dynamic> restaurant) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Retirer des favoris'),
          content: Text('Êtes-vous sûr de vouloir retirer "${restaurant['name']}" de vos favoris ?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                _removeFromFavorites(restaurant['id']);
                Navigator.of(context).pop();
                _showSnackBar(context, '"${restaurant['name']}" retiré des favoris');
              },
              child: const Text(
                'Retirer',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  // ==================== SUPPRIMER DES FAVORIS ====================
  void _removeFromFavorites(int restaurantId) {
    setState(() {
      favoriteRestaurants.removeWhere((restaurant) => restaurant['id'] == restaurantId);
    });
    
    // Ici vous pouvez aussi sauvegarder dans les préférences ou base de données
    _saveFavoritesToStorage();
  }

  // ==================== SAUVEGARDE DES FAVORIS ====================
  void _saveFavoritesToStorage() {
    // Simulation de sauvegarde dans les préférences partagées
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // prefs.setString('favorites', jsonEncode(favoriteRestaurants));
    
    print('Favoris sauvegardés: ${favoriteRestaurants.length} restaurants');
  }

  // ==================== SNACKBAR HELPER ====================
  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.favorite_border, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(20),
        backgroundColor: AppColors.primary,
      ),
    );
  }
}