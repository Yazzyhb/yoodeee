import 'package:flutter/material.dart';
import '../models/restaurantI_model.dart';
import '../pages/menu_page.dart';

class RestaurantCard extends StatefulWidget {
  final RestaurantModel restaurant;

  const RestaurantCard({super.key, required this.restaurant});

  @override
  State<RestaurantCard> createState() => _RestaurantCardState();
}

class _RestaurantCardState extends State<RestaurantCard> {
  bool isFavorite = false; // État du favori

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Naviguer vers le menu
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MenuPage(restaurant: widget.restaurant),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                widget.restaurant.image,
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
                  Text(widget.restaurant.name,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(widget.restaurant.phone,
                      style: const TextStyle(color: Colors.black54)),
                  Text(widget.restaurant.address,
                      style: const TextStyle(color: Colors.black87)),
                ],
              ),
            ),
            // Cœur cliquable
            GestureDetector(
              onTap: () {
                setState(() {
                  isFavorite = !isFavorite; // changer l'état
                });
              },
              child: Icon(
                isFavorite
                    ? Icons.favorite
                    : Icons.favorite_border, // icône selon l'état
                color: Colors.pink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
