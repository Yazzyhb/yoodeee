import 'package:flutter/material.dart';
import '../services/restaurant_service.dart';
import '../models/restaurants.dart';
import '../widgets/plat_card.dart';

class RestaurantDetailPage extends StatefulWidget {
  final Restaurant restaurant; // ← Supprimez restaurantId

  const RestaurantDetailPage({
    Key? key, 
    required this.restaurant, // ← Gardez seulement restaurant
  }) : super(key: key);

  @override
  _RestaurantDetailPageState createState() => _RestaurantDetailPageState();
}

class _RestaurantDetailPageState extends State<RestaurantDetailPage> {
  // Supprimez RestaurantService et _loadRestaurant()
  // Utilisez directement widget.restaurant

  @override
  Widget build(BuildContext context) {
    final restaurant = widget.restaurant; // ← Accédez directement au restaurant
    final platsEnReduction = restaurant.plats.where((plat) => plat.discountPercentage != null).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(restaurant.name), // ← Plus besoin de condition de chargement
        backgroundColor: Colors.orange,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image du restaurant - CORRIGEZ ICI
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(restaurant.imageUrl), // ← Utilisez AssetImage
                  fit: BoxFit.cover,
                ),
              ),
            ),
            
            // Informations du restaurant
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(restaurant.name, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  SizedBox(height: 12),
                  Row(children: [Icon(Icons.location_on), SizedBox(width: 8), Text(restaurant.address)]),
                  SizedBox(height: 8),
                  Row(children: [Icon(Icons.phone), SizedBox(width: 8), Text(restaurant.phone)]),
                  SizedBox(height: 16),
                  
                  // Plats en réduction
                  if (platsEnReduction.isNotEmpty) ...[
                    Text('📉 Plats en réduction', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    SizedBox(height: 12),
                    Column(children: platsEnReduction.map((plat) => PlatCard(plat: plat)).toList()),
                  ] else ...[
                    Center(
                      child: Column(
                        children: [
                          Icon(Icons.local_offer, size: 64, color: Colors.grey),
                          SizedBox(height: 8),
                          Text('Aucun plat en réduction', style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}