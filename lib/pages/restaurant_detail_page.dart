import 'package:flutter/material.dart';
import '../services/restaurant_service.dart';
import '../models/restaurants.dart';
import '../widgets/plat_card.dart';

class RestaurantDetailPage extends StatefulWidget {
  final String restaurantId;

  const RestaurantDetailPage({Key? key, required this.restaurantId}) : super(key: key);

  @override
  _RestaurantDetailPageState createState() => _RestaurantDetailPageState();
}

class _RestaurantDetailPageState extends State<RestaurantDetailPage> {
  final RestaurantService _restaurantService = RestaurantService();
  Restaurant? restaurant;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadRestaurant();
  }

  Future<void> _loadRestaurant() async {
    final result = await _restaurantService.getRestaurantById(widget.restaurantId);
    setState(() {
      restaurant = result;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(restaurant?.name ?? 'Chargement...'),
        backgroundColor: Colors.orange,
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (isLoading) {
      return Center(child: CircularProgressIndicator());
    }

    if (restaurant == null) {
      return Center(child: Text('Restaurant non trouvé'));
    }

    return _buildRestaurantDetails();
  }

  Widget _buildRestaurantDetails() {
    final restaurant = this.restaurant!;
    final platsEnReduction = restaurant.plats.where((plat) => plat.discountPercentage != null).toList();

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image du restaurant
          Container(
            height: 200,
            width: double.infinity,
            color: Colors.grey[300],
            child: Icon(Icons.restaurant, size: 80, color: Colors.grey[600]),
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
                ] else
                  Center(child: Column(children: [Icon(Icons.local_offer, size: 64), Text('Aucun plat en réduction')])),
              ],
            ),
          ),
        ],
      ),
    );
  }
}