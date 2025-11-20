import 'package:flutter/material.dart';
import '../services/restaurant_service.dart';
import '../models/restaurants.dart';
// ignore: unused_import
import 'restaurant_detail_page.dart';

class RestaurantListPage extends StatefulWidget {
  final String category;

  const RestaurantListPage({Key? key, required this.category}) : super(key: key);

  @override
  _RestaurantListPageState createState() => _RestaurantListPageState();
}

class _RestaurantListPageState extends State<RestaurantListPage> {
  final RestaurantService _restaurantService = RestaurantService();
  List<Restaurant> restaurants = [];
  List<Restaurant> filteredRestaurants = [];
  bool isLoading = true;
  Map<String, bool> favorites = {};
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadRestaurants();
    _searchController.addListener(_filterRestaurants);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadRestaurants() async {
    final results = await _restaurantService.getRestaurantsByCategory(widget.category);
    setState(() {
      restaurants = results;
      filteredRestaurants = results;
      for (var restaurant in results) {
        favorites[restaurant.id] = false;
      }
      isLoading = false;
    });
  }

  void _filterRestaurants() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        filteredRestaurants = restaurants;
      } else {
        filteredRestaurants = restaurants.where((restaurant) {
          return restaurant.name.toLowerCase().contains(query) ||
                 restaurant.address.toLowerCase().contains(query);
        }).toList();
      }
    });
  }

  void _toggleFavorite(String restaurantId) {
    setState(() {
      favorites[restaurantId] = !(favorites[restaurantId] ?? false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Restaurants ${_getCategoryTitle(widget.category)}'),
        backgroundColor: Colors.orange,
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (isLoading) {
      return Center(child: CircularProgressIndicator());
    }

    return Column(
      children: [
        // Bannière d'en-tête avec image de la catégorie
        _buildCategoryHeader(),
        
        // Barre de recherche
        _buildSearchBar(),
        
        // Liste des restaurants
        Expanded(
          child: _buildRestaurantList(),
        ),
      ],
    );
  }

  Widget _buildCategoryHeader() {
  final imagePath = _getCategoryImage(widget.category);
  
  // DEBUG - Affiche le chemin dans la console
  print("🔄 DEBUG: Chemin de l'image = $imagePath");
  print("🔄 DEBUG: Catégorie = ${widget.category}");
  
  return Container(
    height: 150,
    width: double.infinity,
    child: Stack(
      children: [
        // Image avec gestion d'erreur
        Image.asset(
          imagePath,
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
          errorBuilder: (context, error, stackTrace) {
            // Ce code s'exécute SI l'image ne peut pas être chargée
            print("❌ ERREUR: Impossible de charger l'image");
            print("❌ Chemin: $imagePath");
            print("❌ Erreur: $error");
            
            return Container(
              color: Colors.red, // Rouge vif pour voir l'erreur
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error, color: Colors.white, size: 50),
                    SizedBox(height: 10),
                    Text(
                      'IMAGE NON TROUVÉE',
                      style: TextStyle(
                        color: Colors.white, 
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      imagePath,
                      style: TextStyle(color: Colors.white, fontSize: 12),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Vérifiez le nom du fichier',
                      style: TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        // Gradient par-dessus l'image
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [
                Colors.black.withOpacity(0.7),
                Colors.transparent,
              ],
            ),
          ),
          child: Center(
            child: Text(
              _getCategoryTitle(widget.category),
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Rechercher un menu...',
          prefixIcon: Icon(Icons.search, color: Colors.orange),
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }

  Widget _buildRestaurantList() {
    if (filteredRestaurants.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text('Aucun restaurant trouvé'),
            SizedBox(height: 8),
            Text(
              'Essayez avec d\'autres termes',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: filteredRestaurants.length,
      itemBuilder: (context, index) {
        final restaurant = filteredRestaurants[index];
        return _buildRestaurantCard(restaurant);
      },
    );
  }

 Widget _buildRestaurantCard(Restaurant restaurant) {
  return GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => RestaurantDetailPage(restaurant: restaurant),
        ),
      );
    },
    child: Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            // Avatar/Logo du restaurant
            CircleAvatar(
              backgroundColor: Colors.grey[300],
              radius: 24,
              child: Icon(Icons.restaurant, color: Colors.orange),
            ),
            
            SizedBox(width: 12),
            
            // Informations du restaurant
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    restaurant.name,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    restaurant.address,
                    style: TextStyle(color: Colors.grey[600], fontSize: 14),
                  ),
                  SizedBox(height: 2),
                  Text(
                    restaurant.phone,
                    style: TextStyle(color: Colors.grey[600], fontSize: 14),
                  ),
                ],
              ),
            ),
            
            // Cœur favori
            IconButton(
              icon: Icon(
                favorites[restaurant.id] ?? false 
                    ? Icons.favorite 
                    : Icons.favorite_border,
                color: Colors.red,
                size: 28,
              ),
              onPressed: () => _toggleFavorite(restaurant.id),
            ),
            
            // Flèche de navigation
            Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
          ],
        ),
      ),
    ),
  );
}
  String _getCategoryTitle(String category) {
    switch (category) {
      case 'traditionnel': return 'Traditionnels';
      case 'fastfood': return 'Fast Food';
      case 'coffeeshops': return 'Coffeeshops';
      case 'restau': return 'Restaurants';
      default: return category;
    }
  }

  String _getCategoryImage(String category) {
    switch (category) {
      case 'traditionnel': 
        return 'assets/categories/couscous-Par-M.studio-min (1).jpg'; // Couscous
      case 'fastfood': 
        return 'assets/categories/fastfood.jpg'; // Burger
      case 'coffeeshops': 
        return 'assets/categories/coffeshops.jpg'; // Café
      case 'restau': 
        return 'assets/categories/riiisto.jpeg'; // Restaurant
      default: 
        return 'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80';
    }
  }
}