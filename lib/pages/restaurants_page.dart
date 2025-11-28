import 'package:flutter/material.dart';
import '../services/restaurantI_service.dart';
import '../widgets/restaurant_card.dart';
import '../pages/home_page.dart'; // Assure-toi que le chemin est correct

class RestaurantsPage extends StatefulWidget {
  final String category;

  const RestaurantsPage({super.key, required this.category});

  @override
  State<RestaurantsPage> createState() => _RestaurantsPageState();
}

class _RestaurantsPageState extends State<RestaurantsPage> {
  String searchText = '';
  int _currentIndex = 1; // Discover par défaut

  @override
  Widget build(BuildContext context) {
    // Filtrage des restaurants selon la catégorie et le texte de recherche
    final restaurants = RestaurantService.getRestaurantsByCategory(widget.category)
        .where((r) =>
            r.name.toLowerCase().contains(searchText.toLowerCase()) ||
            r.address.toLowerCase().contains(searchText.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // IMAGE + BOUTON BACK
          Stack(
            children: [
              Image.asset(
                "assets/images/resto.jpg",
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Positioned(
                top: 40,
                left: 16,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.85),
                      shape: BoxShape.circle,
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0, 3),
                        )
                      ],
                    ),
                    child: const Icon(
                      Icons.arrow_back,
                       color: Colors.pink,
                      size: 24,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // TITRE
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(
              "Restaurants ${widget.category}",
              style: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),

          // BARRE DE RECHERCHE
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Rechercher un restaurant par nom ou adresse...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
          ),

          // LISTE DES RESTAURANTS
          Expanded(
            child: restaurants.isNotEmpty
                ? ListView.builder(
                    itemCount: restaurants.length,
                    itemBuilder: (context, index) {
                      return RestaurantCard(restaurant: restaurants[index]);
                    },
                  )
                : const Center(
                    child: Text(
                      'Aucun restaurant trouvé',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
          )
        ],
      ),
      // ==================== BOTTOM NAVIGATION ====================
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color.fromARGB(255, 233, 91, 30), // Ou AppColors.primary si tu l'as défini
      unselectedItemColor: Colors.grey,
      onTap: (index) {
        setState(() {
          _currentIndex = index;
        });
        if (index == 0) {
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => const HomePage()));
        } else if (index == 1) {
          // Déjà sur Discover
        } else if (index == 2) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Quiz page pas encore implémentée")),
          );
        } else if (index == 3) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Points page pas encore implémentée")),
          );
        } else if (index == 4) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Profile page pas encore implémentée")),
          );
        }
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.explore_outlined), label: 'Discover'),
        BottomNavigationBarItem(icon: Icon(Icons.quiz_outlined), label: 'Quiz'),
        BottomNavigationBarItem(icon: Icon(Icons.stars_outlined), label: 'Points'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
      ],
    );
  }
}
