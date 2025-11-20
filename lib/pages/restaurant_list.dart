import 'package:flutter/material.dart';
import '../services/restaurant_service.dart';
import '../models/restaurants.dart';
import 'restaurant_detail_page.dart'; // ← Doit être correct

class RestaurantListPage extends StatefulWidget {
  final String category;

  const RestaurantListPage({Key? key, required this.category}) : super(key: key);

  @override
  _RestaurantListPageState createState() => _RestaurantListPageState();
}

class _RestaurantListPageState extends State<RestaurantListPage> {
  final RestaurantService _restaurantService = RestaurantService();
  List<Restaurant> restaurants = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadRestaurants();
  }

  Future<void> _loadRestaurants() async {
    final results = await _restaurantService.getRestaurantsByCategory(widget.category);
    setState(() {
      restaurants = results;
      isLoading = false;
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

    if (restaurants.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.restaurant, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text('Aucun restaurant trouvé'),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: restaurants.length,
      itemBuilder: (context, index) {
        final restaurant = restaurants[index];
        return Card(
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.grey[300],
              child: Icon(Icons.restaurant, color: Colors.orange),
            ),
            title: Text(restaurant.name, style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(restaurant.address),
                Text(restaurant.phone),
              ],
            ),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => RestaurantDetailPage(restaurantId: restaurant.id),
                ),
              );
            },
          ),
        );
      },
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
}