import 'package:flutter/material.dart';
import '../utils/constants.dart';
import 'settings_page.dart';
import 'favorites_page.dart';
import 'history_page.dart';
import 'notifications_page.dart';
import 'welcome_page.dart';
import 'home_page.dart';
import 'discover_page.dart';
import 'quiz_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Profil',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // ==================== PROFILE HEADER ====================
                  _buildProfileHeader(),
                  
                  const SizedBox(height: 30),
                  
                  // ==================== STATISTICS SECTION ====================
                  _buildStatisticsSection(),
                  
                  const SizedBox(height: 30),
                  
                  // ==================== MENU OPTIONS ====================
                  _buildMenuOptions(context),
                  
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          
          // ==================== BOTTOM NAVIGATION ====================
          _buildBottomNav(context),
        ],
      ),
    );
  }

  // ==================== PROFILE HEADER ====================
  Widget _buildProfileHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary.withOpacity(0.2),
            ),
            child: const Icon(
              Icons.person,
              size: 40,
              color: AppColors.primary,
            ),
          ),
          
          const SizedBox(width: 16),
          
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Sara Benali',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.email_outlined,
                      size: 16,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'signi@gmail.com',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'Etudiante',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== STATISTICS SECTION ====================
  Widget _buildStatisticsSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildStatItem(
            '0',
            'points accumulés',
            Icons.stars_outlined,
            AppColors.primary,
          ),
          
          const SizedBox(height: 20),
          
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  '12',
                  'Restaurants visités',
                  Icons.restaurant_outlined,
                  Colors.green,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildStatItem(
                  '600',
                  'Economies requises',
                  Icons.savings_outlined,
                  Colors.blue,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 20),
          
          _buildStatItem(
            '10',
            'Offres utilisées',
            Icons.local_offer_outlined,
            Colors.orange,
          ),
        ],
      ),
    );
  }

  // ==================== SINGLE STAT ITEM ====================
  Widget _buildStatItem(String value, String label, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                  maxLines: 2,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== MENU OPTIONS ====================
  Widget _buildMenuOptions(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildMenuOption(
            Icons.settings_outlined,
            'Paramètres',
            onTap: () {
              Navigator.push(
                context, 
                MaterialPageRoute(builder: (context) => const SettingsPage())
              );
            },
          ),
          _buildDivider(),
          _buildMenuOption(
            Icons.favorite_outline,
            'Favoris',
            onTap: () {
              Navigator.push(
                context, 
                MaterialPageRoute(builder: (context) => const FavoritesPage())
              );
            },
          ),
          _buildDivider(),
          _buildMenuOption(
            Icons.notifications_outlined,
            'Notifications',
            onTap: () {
              Navigator.push(
                context, 
                MaterialPageRoute(builder: (context) => const NotificationsPage())
              );
            },
          ),
          _buildDivider(),
          _buildMenuOption(
            Icons.history_outlined,
            'Historiques',
            onTap: () {
              Navigator.push(
                context, 
                MaterialPageRoute(builder: (context) => const HistoryPage())
              );
            },
          ),
          _buildDivider(),
          _buildMenuOption(
            Icons.logout_outlined,
            'Se déconnecter',
            isLogout: true,
            onTap: () {
              _showLogoutDialog(context);
            },
          ),
        ],
      ),
    );
  }

  // ==================== SINGLE MENU OPTION ====================
  Widget _buildMenuOption(IconData icon, String title, {
    required VoidCallback onTap,
    bool isLogout = false,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: isLogout ? Colors.red : Colors.grey[700],
        size: 24,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: isLogout ? Colors.red : Colors.black,
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        color: isLogout ? Colors.red : Colors.grey,
        size: 16,
      ),
      onTap: onTap,
    );
  }

  // ==================== DIALOGUE DE DÉCONNEXION ====================
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Se déconnecter'),
          content: const Text('Êtes-vous sûr de vouloir vous déconnecter ?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                // Fermer le dialogue
                Navigator.of(context).pop();
                
                // Afficher le message de déconnexion
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Déconnexion réussie"),
                    duration: Duration(seconds: 1),
                  ),
                );
                
                // Utiliser un Future.delayed pour s'assurer que la navigation se fait après la fermeture du dialogue
                Future.delayed(const Duration(milliseconds: 100), () {
                  // Rediriger vers la Welcome Page en supprimant toute la pile de navigation
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const WelcomePage()),
                    (Route<dynamic> route) => false,
                  );
                });
              },
              child: const Text(
                'Déconnecter',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  // ==================== DIVIDER ====================
  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Divider(
        height: 1,
        color: Colors.grey[300],
      ),
    );
  }

  // ==================== BOTTOM NAVIGATION ====================
Widget _buildBottomNav(BuildContext context) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 10,
          offset: const Offset(0, -2),
        ),
      ],
    ),
    padding: const EdgeInsets.symmetric(vertical: 12),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        // HOME
        IconButton(
          icon: const Icon(Icons.home_outlined, color: Colors.grey, size: 28),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const HomePage()),
            );
          },
        ),

        // DISCOVER
        IconButton(
          icon: const Icon(Icons.explore_outlined, color: Colors.grey, size: 28),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const DiscoverPage()),
            );
          },
        ),

        // QUIZ
        IconButton(
          icon: const Icon(Icons.quiz_outlined, color: Colors.grey, size: 28),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const QuizPage()),
            );
          },
        ),

        // POINTS
       IconButton(
  icon: const Icon(Icons.stars_outlined, color: Colors.grey, size: 28),
  onPressed: () {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Page Points pas encore implémentée"),
      ),
    );
  },
),

        // PROFILE (current page)
        IconButton(
          icon: const Icon(Icons.person, color: AppColors.primary, size: 28),
          onPressed: () {
            // Already here
          },
        ),
      ],
    ),
  );
}
}