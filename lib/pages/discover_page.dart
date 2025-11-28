import 'package:flutter/material.dart';
import 'home_page.dart'; // Assure-toi que le chemin est correct
import 'quiz_page.dart';
import 'profile_page.dart';
import '../utils/constants.dart'; // Pour AppColors si tu l'utilises
import '../pages/restaurants_page.dart';

class DiscoverPage extends StatefulWidget {
  const DiscoverPage({super.key});

  @override
  State<DiscoverPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends State<DiscoverPage> {
  final List<Map<String, String>> allCategories = [
    {"image": "assets/images/italien.png", "title": "Italien"},
    {"image": "assets/images/tacos.jpg", "title": "Tacos"},
    {"image": "assets/images/pizzaI.jpg", "title": "Pizza"},
    {"image": "assets/images/matcha.jpg", "title": "Matcha"},
    {"image": "assets/images/turc.jpg", "title": "Turque"},
    {"image": "assets/images/milkshake.jpg", "title": "Milkshake"},
    {"image": "assets/images/smoothie.jpg", "title": "Smoothie"},
    {"image": "assets/images/glaces.jpg", "title": "Glaces"},
    {"image": "assets/images/brunch.jpg", "title": "Brunch"},
    {"image": "assets/images/indien.png", "title": "Indien"},
    {"image": "assets/images/iced.png", "title": "Iced Coffee"},
    {"image": "assets/images/suchi.png", "title": "Sushi"},
  ];

  List<Map<String, String>> filteredCategories = [];

  @override
  void initState() {
    super.initState();
    filteredCategories = allCategories;
  }

  void filterSearch(String query) {
    final results = allCategories.where((category) {
      final titleLower = category["title"]!.toLowerCase();
      final queryLower = query.toLowerCase();
      return titleLower.contains(queryLower);
    }).toList();

    setState(() {
      filteredCategories = results;
    });
  }

  int _currentIndex = 1; // Discover est le 2ème bouton

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                "assets/images/resto.jpg",
                width: double.infinity,
                height: 210,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 3),
                    )
                  ],
                ),
                child: TextField(
                  onChanged: (value) => filterSearch(value),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: "Search Menu",
                    prefixIcon: Icon(Icons.search, color: Colors.grey),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                childAspectRatio: 1.8,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: filteredCategories.map((category) {
                  return categoryCard(category["image"]!, category["title"]!);
                }).toList(),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget categoryCard(String image, String title) {
  return GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => RestaurantsPage(category: title),
        ),
      );
    },
    child: Container(
      decoration: BoxDecoration(
        color: Colors.pink.shade50,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(image, width: 70, height: 70, fit: BoxFit.cover),
          ),
          const SizedBox(width: 12),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    ),
  );
}


  // ==================== BOTTOM NAVIGATION ====================
  Widget _buildBottomNav(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: Colors.grey,
      onTap: (index) {
        setState(() {
          _currentIndex = index;
        });
        if (index == 0) {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const HomePage()));
        } else if (index == 1) {
          // Already on Discover, pas besoin de push
        } else if (index == 2) {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const QuizPage()));
          // Exemple pour Quiz
           // ScaffoldMessenger.of(context).showSnackBar(
            //const SnackBar(content: Text("Quiz page pas encore implémentée")),
        } else if (index == 3) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Points page pas encore implémentée")),
          );
        }  else if (index == 4) {
          Navigator.push(
            context, 
            MaterialPageRoute(builder: (context) => const ProfilePage())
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
