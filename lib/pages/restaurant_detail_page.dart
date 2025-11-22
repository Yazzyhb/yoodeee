import 'package:flutter/material.dart';
import '../services/restaurant_service.dart';
import '../models/restaurants.dart';
import '../widgets/plat_card.dart';

class RestaurantDetailPage extends StatefulWidget {
  final Restaurant restaurant;

  const RestaurantDetailPage({super.key, required this.restaurant});

  @override
  State<RestaurantDetailPage> createState() => _RestaurantDetailPageState();
}

class _RestaurantDetailPageState extends State<RestaurantDetailPage> {
  bool isFavorite = false;

  Widget buildStars(double rating) {
    List<Widget> stars = [];

    for (int i = 1; i <= 5; i++) {
      if (i <= rating) {
        stars.add(const Icon(Icons.star, color: Colors.amber, size: 20));
      } else if (i - rating <= 0.5) {
        stars.add(const Icon(Icons.star_half, color: Colors.amber, size: 20));
      } else {
        stars.add(const Icon(Icons.star_border, color: Colors.amber, size: 20));
      }
    }
    return Row(children: stars);
  }

  @override
  Widget build(BuildContext context) {
    final restaurant = widget.restaurant;
    final platsReduc = restaurant.plats
        .where((p) => p.discountPercentage != null)
        .toList();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFF4E1), Color(0xFFFFE0B2)],
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // ▷▷▷ IMAGE + HEADER BOUTONS
              Stack(
                children: [
                  // Image restaurant
                  Container(
                    height: 260,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(restaurant.imageUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  // Boutons (retour + favoris + partage)
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Retour
                          _circleButton(
                            icon: Icons.arrow_back,
                            onTap: () => Navigator.pop(context),
                            backgroundColor: Colors.white,
                            iconColor: Colors.orange,
                          ),

                          Row(
                            children: [
                              // Favoris
                              _circleButton(
                                icon: isFavorite
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                onTap: () => setState(() {
                                  isFavorite = !isFavorite;
                                }),
                                backgroundColor: Colors.white,
                                iconColor: Colors.orange,
                              ),
                              const SizedBox(width: 10),

                              // Partage
                              _circleButton(
                                icon: Icons.share,
                                onTap: () {},
                                backgroundColor: Colors.white,
                                iconColor: Colors.orange,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              // ▷▷▷ CONTAINER ARRONDI AVEC BACKGROUND AMÉLIORÉ
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 24,
                  horizontal: 20,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(26),
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 15,
                      offset: Offset(0, -5),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Nom + étoiles
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          restaurant.name,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            shadows: [
                              Shadow(
                                color: Colors.black12,
                                offset: Offset(0, 1),
                                blurRadius: 2,
                              ),
                            ],
                          ),
                        ),
                        buildStars(restaurant.rating),
                      ],
                    ),

                    const SizedBox(height: 5),

                    Text(
                      restaurant.category,
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 18),

                    // ▷ Infos (adresse / horaires / téléphone)
                    Row(
                      children: [
                        const Icon(Icons.location_on, color: Colors.orange),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            restaurant.address,
                            style: const TextStyle(fontSize: 14),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: const [
                        Icon(Icons.access_time, color: Colors.orange),
                        SizedBox(width: 8),
                        Text("10h – 22h", style: TextStyle(fontSize: 14)),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        const Icon(Icons.phone, color: Colors.orange),
                        const SizedBox(width: 8),
                        Text(
                          restaurant.phone,
                          style: const TextStyle(fontSize: 14),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Description
                    const Text(
                      "Description",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      restaurant.description ?? "Description non disponible.",
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                        height: 1.4,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Plats en réduction
                    const Text(
                      "Plats en réduction",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),

                    if (platsReduc.isEmpty)
                      Center(
                        child: Column(
                          children: const [
                            Icon(
                              Icons.local_offer,
                              size: 60,
                              color: Colors.grey,
                            ),
                            SizedBox(height: 10),
                            Text(
                              "Aucun plat en réduction",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      )
                    else
                      Column(
                        children: platsReduc
                            .map((plat) => PlatCard(plat: plat))
                            .toList(),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ▷ Bouton rond classique blanc avec icône colorée
  Widget _circleButton({
    required IconData icon,
    required VoidCallback onTap,
    Color backgroundColor = Colors.white,
    Color iconColor = Colors.orange,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: BoxShape.circle,
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Icon(icon, color: iconColor, size: 26),
      ),
    );
  }
}

String getPlatImage(String platName) {
  switch (platName.toLowerCase()) {
    case 'americano':
      return 'assets/plats/americano.jpg';
    case 'baklava':
      return 'assets/plats/baklava.jpg';
    case 'brownie':
      return 'assets/plats/brownie.jpg';
    case 'burger_gourmet':
      return 'assets/plats/burger_gourmet.jpg';
    case 'cappuccino':
      return 'assets/plats/cappuccino.jpg';
    case 'chakhchooukha':
      return 'assets/plats/chakhchooukha.jpg';
    case 'cheeseburger':
      return 'assets/plats/cheeseburger.jpg';
    case 'cheesecake':
      return 'assets/plats/cheesecake.jpg';
    case 'cote_boeuf':
      return 'assets/plats/cote_boeuf.jpg';
    case 'couscous':
      return 'assets/plats/couscous.jpg';
    case 'couscous_poisson':
      return 'assets/plats/couscous_poisson.jpg';
    case 'couscous_vegetarien':
      return 'assets/plats/couscous_vegetarien.jpg';
    case 'couscous_viande':
      return 'assets/plats/couscous_viande.jpg';
    case 'croissant':
      return 'assets/plats/croissant.jpg';
    case 'double_cheeseburger':
      return 'assets/plats/double_cheeseburger.jpg';
    case 'entrecote':
      return 'assets/plats/entrecote.jpg';
    case 'frites':
      return 'assets/plats/frites.jpg';
    case 'hotdog':
      return 'assets/plats/hotdog.jpg';
    case 'lasagne':
      return 'assets/plats/lasagne.jpg';
    case 'latte':
      return 'assets/plats/latte.jpg';
    default:
      return 'assets/plats/default.jpg'; // image par défaut si le nom n'existe pas
  }
}
