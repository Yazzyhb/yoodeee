import 'package:flutter/material.dart';
import '../services/restaurant_service.dart';
import '../models/restaurants.dart';
import 'restaurant_detail_page.dart';

class CategoryRestaurantsPage extends StatefulWidget {
  final String category;

  const CategoryRestaurantsPage({super.key, required this.category});

  @override
  _CategoryRestaurantsPageState createState() =>
      _CategoryRestaurantsPageState();
}

class _CategoryRestaurantsPageState extends State<CategoryRestaurantsPage> {
  final TextEditingController _searchController = TextEditingController();
  List<Restaurant> restaurants = [];
  Map<String, bool> favorites = {}; // <-- Utiliser String (restaurant.id)

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
    loadRestaurants();
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    // setState pour mettre à jour le résultat quand l'utilisateur tape
    setState(() {});
  }

  Future<void> loadRestaurants() async {
    setState(() => isLoading = true);
    restaurants = await RestaurantService().getRestaurantsByCategory(
      widget.category,
    );
    // Initialiser les favoris (false par défaut) pour chaque restaurant
    for (var r in restaurants) {
      favorites[r.id] = favorites[r.id] ?? false;
    }
    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final query = _searchController.text.toLowerCase();
    List<Restaurant> filteredRestaurants = restaurants.where((r) {
      if (query.isEmpty) return true;
      return r.name.toLowerCase().contains(query) ||
          r.address.toLowerCase().contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFFFF7F0),
      body: SafeArea(
        child: Column(
          children: [
            _buildCategoryHeader(),
            _buildSearchBar(),
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : filteredRestaurants.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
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
                    )
                  : ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      itemCount: filteredRestaurants.length,
                      itemBuilder: (context, index) {
                        return _buildRestaurantCard(filteredRestaurants[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // -----------------------------
  // HEADER
  // -----------------------------
  Widget _buildCategoryHeader() {
    final imagePath = _getCategoryImage(widget.category);

    return ClipRRect(
      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.circular(30),
        bottomRight: Radius.circular(30),
      ),
      child: Stack(
        children: [
          // Gestion d'erreur si l'image n'existe pas
          Image.asset(
            imagePath,
            width: double.infinity,
            height: 210,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: double.infinity,
                height: 210,
                color: Colors.grey[300],
                child: const Center(
                  child: Icon(Icons.broken_image, size: 48, color: Colors.grey),
                ),
              );
            },
          ),

          // Gradient sombre
          Container(
            height: 210,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [Colors.black.withOpacity(0.7), Colors.transparent],
              ),
            ),
          ),

          // Bouton retour
          Positioned(
            top: 25,
            left: 16,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.85),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.orange),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),

          // Titre catégorie
          Positioned(
            bottom: 20,
            left: 16,
            child: Text(
              _getCategoryTitle(widget.category),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // -----------------------------
  // SEARCH BAR
  // -----------------------------
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: TextField(
          controller: _searchController,
          decoration: const InputDecoration(
            hintText: "Rechercher un menu...",
            prefixIcon: Icon(Icons.search, color: Colors.orange),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 16),
          ),
        ),
      ),
    );
  }

  // -----------------------------
  // RESTAURANT CARD
  // -----------------------------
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
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFFFE5D0), Color(0xFFFFF3E6)],
          ),
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // Image
            ClipRRect(
              borderRadius: BorderRadius.circular(40),
              child: Image.asset(
                restaurant.imageUrl,
                width: 55,
                height: 55,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 55,
                    height: 55,
                    color: Colors.grey[300],
                    child: const Icon(Icons.restaurant, color: Colors.grey),
                  );
                },
              ),
            ),

            const SizedBox(width: 12),

            // Infos resto
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    restaurant.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    restaurant.address,
                    style: TextStyle(color: Colors.grey[700], fontSize: 14),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    restaurant.phone,
                    style: TextStyle(color: Colors.grey[600], fontSize: 13),
                  ),
                ],
              ),
            ),

            // Cœur favoris
            Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: Icon(
                  favorites[restaurant.id] == true
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: Colors.red,
                ),
                onPressed: () {
                  setState(() {
                    favorites[restaurant.id] =
                        !(favorites[restaurant.id] ?? false);
                  });
                },
              ),
            ),

            const SizedBox(width: 6),

            // Flèche
            Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.orange,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // -----------------------------
  // UTILITAIRES
  // -----------------------------
  String _getCategoryImage(String category) {
    switch (category) {
      case "traditionnel":
        return "assets/categories/couscous-Par-M.studio-min (1).jpg";
      case "fastfood":
        return "assets/categories/fastfood.jpg";
      case "coffeeshops":
        return "assets/categories/coffeshops.jpg";
      case "restau":
        return "assets/categories/riiisto.jpeg";
      default:
        return "assets/categories/default.jpg";
    }
  }

  String _getCategoryTitle(String category) {
    switch (category) {
      case "traditionnel":
        return "Traditionnels";
      case "fastfood":
        return "Fast Food";
      case "coffeeshops":
        return "Coffeeshops";
      case "restau":
        return "Restaurants";
      default:
        return "Catégorie";
    }
  }
}
