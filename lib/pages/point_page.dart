// pages/points_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/points_service.dart';

class PointsPage extends StatelessWidget {
  const PointsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pointsService = Provider.of<PointsService>(context);
    final pointsCumules = pointsService.points;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Mes Points',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            
            // Section Points
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$pointsCumules pts',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Points cumulés',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 8),
            
            // Ligne de séparation
            Divider(
              color: Colors.grey[300],
              thickness: 1,
            ),
            
            const SizedBox(height: 8),
            
            // Offre Café Aroma
            _buildOfferItem(
              title: 'Boisson gratuite chez Café Aroma',
              pointsRequired: 3,
              pointsCurrent: pointsCumules,
              onUse: () => _utiliserOffre(context, 3, 'Boisson gratuite chez Café Aroma', pointsService),
            ),
            
            const SizedBox(height: 16),
            
            // Ligne de séparation
            Divider(
              color: Colors.grey[300],
              thickness: 1,
            ),
            
            const SizedBox(height: 16),
            
            // Offre Burger Street
            _buildOfferItem(
              title: 'Menu étudiant offert chez Burger Street',
              pointsRequired: 10,
              pointsCurrent: pointsCumules,
              onUse: () => _utiliserOffre(context, 10, 'Menu étudiant offert chez Burger Street', pointsService),
            ),
            
            const SizedBox(height: 16),
            
            // Ligne de séparation
            Divider(
              color: Colors.grey[300],
              thickness: 1,
            ),
            
            const SizedBox(height: 16),
            
            // Offre Walcake
            _buildOfferItem(
              title: 'Dessert offert chez walcake',
              pointsRequired: 15,
              pointsCurrent: pointsCumules,
              onUse: () => _utiliserOffre(context, 15, 'Dessert offert chez walcake', pointsService),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOfferItem({
    required String title,
    required int pointsRequired,
    required int pointsCurrent,
    required VoidCallback onUse,
  }) {
    bool isAvailable = pointsCurrent >= pointsRequired;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Disponible à partir de $pointsRequired points',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 12),
        Align(
          alignment: Alignment.centerRight,
          child: ElevatedButton(
            onPressed: isAvailable ? onUse : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: isAvailable ? Colors.blue[800] : Colors.grey[400],
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            ),
            child: const Text(
              'Profiter',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _utiliserOffre(BuildContext context, int points, String offre, PointsService pointsService) {
    pointsService.usePoints(points);
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Offre "$offre" utilisée! $points points déduits'),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.blue[800],
      ),
    );
  }
}