/*import 'package:flutter/material.dart';
import '../models/restaurant_model.dart';
import '../services/menu_service.dart';
import 'home_page.dart'; // Assure-toi que le chemin est correct

class MenuPage extends StatefulWidget {
  final RestaurantModel restaurant;

  const MenuPage({super.key, required this.restaurant});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  int _currentIndex = 1; // index de la page actuelle (ex: Discover)
  List<bool> favorites = []; // état des cœurs pour chaque plat

  @override
  Widget build(BuildContext context) {
    final menu = MenuService.menuFor(widget.restaurant.name);

    // Initialiser les favoris si vide
    if (favorites.isEmpty) {
      favorites = List<bool>.filled(menu.length, false);
    }

    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: _buildBottomNav(context),
      body: Column(
        children: [
          // IMAGE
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
              "${widget.restaurant.name} Menu",
              style: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),

          // LISTE DES PLATS
          Expanded(
            child: ListView.builder(
              itemCount: menu.length,
              itemBuilder: (context, index) {
                final item = menu[index];

                // Calcul des prix
                double oldPrice = item.price;
                double discount = 0.10; // 10%
                double newPrice = oldPrice * (1 - discount);

                return Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.pink.shade50,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.asset(
                          item.image,
                          width: 70,
                          height: 70,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.name,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 16)),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Text(
                                  "${oldPrice.toStringAsFixed(0)} DA",
                                  style: const TextStyle(
                                    color: Colors.black54,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  "${newPrice.toStringAsFixed(0)} DA",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.pink,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      // ❤️ COEUR FAVORI
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            favorites[index] = !favorites[index];
                          });
                        },
                        child: Icon(
                          favorites[index]
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: favorites[index] ? Colors.pink : Colors.grey,
                          size: 26,
                        ),
                      ),

                      const SizedBox(width: 10),

                      // Badge de réduction
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.redAccent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          "-10%",
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ==================== BOTTOM NAVIGATION ====================
  Widget _buildBottomNav(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color.fromARGB(255, 233, 91, 30),
      unselectedItemColor: Colors.grey,
      onTap: (index) {
        setState(() {
          _currentIndex = index;
        });
        if (index == 0) {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => const HomePage()));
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
        BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined), label: 'Discover'),
        BottomNavigationBarItem(icon: Icon(Icons.quiz_outlined), label: 'Quiz'),
        BottomNavigationBarItem(
            icon: Icon(Icons.stars_outlined), label: 'Points'),
        BottomNavigationBarItem(
            icon: Icon(Icons.person_outline), label: 'Profile'),
      ],
    );
  }
}*/
import 'package:flutter/material.dart';
import '../models/restaurantI_model.dart';
import '../services/menu_service.dart';
import 'home_page.dart';

class MenuPage extends StatefulWidget {
  final RestaurantModel restaurant;

  const MenuPage({super.key, required this.restaurant});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  int _currentIndex = 1;
  List<bool> favorites = [];
  String searchText = "";

  @override
  Widget build(BuildContext context) {
    final menu = MenuService.menuFor(widget.restaurant.name)
        .where((item) =>
            item.name.toLowerCase().contains(searchText.toLowerCase()))
        .toList();

    if (favorites.isEmpty) {
      favorites = List<bool>.filled(menu.length, false);
    }

    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: _buildBottomNav(context),
      body: Column(
        children: [
          // IMAGE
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

          // TITRE + TELEPHONE + ADRESSE
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${widget.restaurant.name} Menu",
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    const Icon(Icons.phone, size: 18, color: Colors.pink),
                    const SizedBox(width: 8),
                    Text(widget.restaurant.phone,
                        style: const TextStyle(
                            color: Colors.black, fontSize: 16)),
                  ],
                ),
                const SizedBox(height: 15),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 18, color: Colors.pink),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(widget.restaurant.address,
                          style: const TextStyle(
                              color: Colors.black, fontSize: 16)),
                    ),
                  ],
                ),
                const SizedBox(height: 30),

                // BARRE DE RECHERCHE
                TextField(
                  onChanged: (value) {
                    setState(() {
                      searchText = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: "Rechercher un plat...",
                    prefixIcon: const Icon(Icons.search, color: Colors.pink),
                    filled: true,
                    fillColor: Colors.grey.shade200,
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 0, horizontal: 16),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),

          // LISTE DES PLATS
          Expanded(
            child: ListView.builder(
              itemCount: menu.length,
              itemBuilder: (context, index) {
                final item = menu[index];

                double oldPrice = item.price;
                double discount = 0.10; // 10%
                double newPrice = oldPrice * (1 - discount);

                return Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.pink.shade50,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.asset(
                          item.image,
                          width: 70,
                          height: 70,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.name,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 16)),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Text(
                                  "${oldPrice.toStringAsFixed(0)} DA",
                                  style: const TextStyle(
                                    color: Colors.black54,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  "${newPrice.toStringAsFixed(0)} DA",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.pink,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      // ❤️ COEUR FAVORI
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            favorites[index] = !favorites[index];
                          });
                        },
                        child: Icon(
                          favorites[index]
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: favorites[index] ? Colors.pink : Colors.grey,
                          size: 26,
                        ),
                      ),

                      const SizedBox(width: 10),

                      // Badge de réduction
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.redAccent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          "-10%",
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // BOTTOM NAVIGATION
  Widget _buildBottomNav(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color.fromARGB(255, 233, 91, 30),
      unselectedItemColor: Colors.grey,
      onTap: (index) {
        setState(() {
          _currentIndex = index;
        });
        if (index == 0) {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => const HomePage()));
        }
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined), label: 'Discover'),
        BottomNavigationBarItem(icon: Icon(Icons.quiz_outlined), label: 'Quiz'),
        BottomNavigationBarItem(
            icon: Icon(Icons.stars_outlined), label: 'Points'),
        BottomNavigationBarItem(
            icon: Icon(Icons.person_outline), label: 'Profile'),
      ],
    );
  }
}
