import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../models/restaurants.dart';

class RestaurantDetailPage extends StatelessWidget {
  final Restaurant? restaurant;
  final Map<String, dynamic>? restaurantMap;

  const RestaurantDetailPage({super.key, this.restaurant, this.restaurantMap});

  String get name => restaurant?.name ?? restaurantMap?['name'] ?? '';
  String get category => restaurant?.category ?? restaurantMap?['category'] ?? '';
  String get imageUrl => restaurant?.imageUrl ?? restaurantMap?['image'] ?? '';
  double get rating => restaurant?.rating ?? (restaurantMap?['rating'] as num?)?.toDouble() ?? 0.0;
  String get description => restaurant?.description ?? restaurantMap?['description'] ?? '';
  String get address => restaurant?.address ?? restaurantMap?['address'] ?? '';
  String get phone => restaurant?.phone ?? restaurantMap?['phone'] ?? '';

  // Menus adaptés pour les restaurants algériens
  final List<Map<String, dynamic>> menuItems = const [
    {
      'category': 'Entrées Algériennes',
      'items': [
        {'name': 'Brik à l\'œuf', 'price': '400 DA', 'description': 'Feuille de brick, œuf, thon et persil'},
        {'name': 'Salade Méchouia', 'price': '350 DA', 'description': 'Poivrons grillés, tomates, ail et huile d\'olive'},
        {'name': 'Chorba Frik', 'price': '300 DA', 'description': 'Soupe traditionnelle au blé vert et viande'},
      ],
    },
    {
      'category': 'Plats Principaux',
      'items': [
        {'name': 'Couscous Royal', 'price': '1200 DA', 'description': 'Semoule, légumes, viandes et merguez'},
        {'name': 'Tajine Dziri', 'price': '900 DA', 'description': 'Tajine de poulet aux pruneaux et amandes'},
        {'name': 'Chakhchoukha', 'price': '800 DA', 'description': 'Galettes émiettées avec sauce tomate et viande'},
      ],
    },
    {
      'category': 'Pizzas & Burgers',
      'items': [
        {'name': 'Pizza Algérienne', 'price': '900 DA', 'description': 'Sauce harissa, merguez, olives et fromage'},
        {'name': 'Burger Merguez', 'price': '700 DA', 'description': 'Pain maison, merguez, frites et salade'},
        {'name': 'Pizza Thon', 'price': '850 DA', 'description': 'Thon, oignons, olives et fromage'},
      ],
    },
    {
      'category': 'Desserts Orientaux',
      'items': [
        {'name': 'Baklava', 'price': '300 DA', 'description': 'Pâtisserie feuilletée au miel et aux amandes'},
        {'name': 'Makroud', 'price': '250 DA', 'description': 'Pâtisserie à la semoule et datte'},
        {'name': 'Qalb El Louz', 'price': '350 DA', 'description': 'Gâteau à la semoule et sirop'},
      ],
    },
    {
      'category': 'Boissons',
      'items': [
        {'name': 'Thé à la Menthe', 'price': '100 DA', 'description': 'Thé vert traditionnel algérien'},
        {'name': 'Jus d\'Orange', 'price': '200 DA', 'description': 'Jus fraîchement pressé'},
        {'name': 'Café Noir', 'price': '80 DA', 'description': 'Café traditionnel algérien'},
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: CustomScrollView(
        slivers: [
          // AppBar avec image
          SliverAppBar(
            expandedHeight: 250,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.asset(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[300],
                    child: const Icon(Icons.restaurant, size: 80, color: Colors.grey),
                  );
                },
              ),
            ),
            pinned: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.favorite, color: Colors.red),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.share, color: Colors.white),
                onPressed: () {},
              ),
            ],
          ),

          // Contenu détaillé
          SliverList(
            delegate: SliverChildListDelegate([
              // En-tête du restaurant
              _buildRestaurantHeader(),

              // Informations pratiques
              _buildInfoSection(),

              // Menu
              _buildMenuSection(),

              const SizedBox(height: 20),
            ]),
          ),
        ],
      ),
    );
  }

  // ==================== EN-TÊTE RESTAURANT ====================
  Widget _buildRestaurantHeader() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      category,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'OUVERT',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 20),
                  const SizedBox(width: 4),
                  Text(
                    rating.toString(),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 20),
              Row(
                children: [
                  const Icon(Icons.location_on, color: Colors.grey, size: 20),
                  const SizedBox(width: 4),
                  const Text(
                    '2.5 km',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 20),
              const Text(
                '800-1500 DA',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.green,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[700],
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  // ==================== SECTION INFORMATIONS ====================
  Widget _buildInfoSection() {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      color: Colors.white,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Informations',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          _buildInfoRow(Icons.location_on, 'Adresse', address),
          _buildInfoRow(Icons.phone, 'Téléphone', phone),
          _buildInfoRow(Icons.access_time, 'Horaires', '9h00 - 22h00'),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== SECTION MENU ====================
  Widget _buildMenuSection() {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'Menu',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ...menuItems.map((category) => _buildMenuCategory(category)).toList(),
        ],
      ),
    );
  }

  Widget _buildMenuCategory(Map<String, dynamic> category) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Text(
            category['category'],
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
        ),
        ...(category['items'] as List).map((item) => _buildMenuItem(item)).toList(),
      ],
    );
  }

  Widget _buildMenuItem(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['name'],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item['description'],
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Text(
            item['price'],
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
