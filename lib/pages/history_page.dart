import 'package:flutter/material.dart';
import '../utils/constants.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  // Données fictives pour l'historique des visites
  final List<Map<String, dynamic>> visitHistory = const [
    {
      'id': 1,
      'restaurantName': 'Konak',
      'date': '28 Oct 2025 à 14:30',
      'discount': '15%',
      'amount': '1200 DA',
      'saved': '600 DA',
      'points': '+1',
    },
    {
      'id': 2,
      'restaurantName': 'Kahwa wa Kitab',
      'date': '25 Oct 2025 à 19:15',
      'discount': '25%',
      'amount': '1200 DA',
      'saved': '400 DA',
      'points': '+1',
    },
    {
      'id': 3,
      'restaurantName': 'Dmascino',
      'date': '22 Oct 2025 à 12:45',
      'discount': '20%',
      'amount': '1400 DA',
      'saved': '200 DA',
      'points': '0',
    },
  ];

  // Données fictives pour l'historique des récompenses
  final List<Map<String, dynamic>> rewardHistory = const [
    {
      'id': 1,
      'rewardName': 'Dessert gratuit',
      'status': 'Utilisé',
      'restaurantName': 'Massgran',
      'date': '20 Oct 2025',
      'isExpired': false,
    },
    {
      'id': 2,
      'rewardName': 'Café offert',
      'status': 'Utilisé',
      'restaurantName': 'Mustino',
      'date': '10 Oct 2025',
      'isExpired': false,
    },
    {
      'id': 3,
      'rewardName': '-30% sur votre commande',
      'status': 'Expiré',
      'restaurantName': 'Pink Panther',
      'date': '5 Oct 2025',
      'isExpired': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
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
            'Historique',
            style: TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          bottom: TabBar(
            labelColor: AppColors.primary,
            unselectedLabelColor: Colors.grey,
            indicatorColor: AppColors.primary,
            tabs: const [
              Tab(text: 'Visites'),
              Tab(text: 'Récompenses'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildVisitsTab(),
            _buildRewardsTab(),
          ],
        ),
      ),
    );
  }

  // ==================== ONGLET VISITES ====================
  Widget _buildVisitsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Statistiques en haut
          _buildStatsHeader(),
          const SizedBox(height: 24),
          
          // Liste des visites
          _buildVisitsList(),
        ],
      ),
    );
  }

  // ==================== STATISTIQUES ====================
  Widget _buildStatsHeader() {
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
          Expanded(
            child: _buildStatItem(
              '600DA',
              'Économies',
              Icons.savings_outlined,
              Colors.green,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _buildStatItem(
              '3',
              'Points gagnés',
              Icons.stars_outlined,
              Colors.amber,
            ),
          ),
        ],
      ),
    );
  }

  // ==================== ITEM STATISTIQUE ====================
  Widget _buildStatItem(String value, String label, IconData icon, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: color,
            size: 24,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  // ==================== LISTE DES VISITES ====================
  Widget _buildVisitsList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Historique des visites',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: visitHistory.length,
          itemBuilder: (context, index) {
            final visit = visitHistory[index];
            return _buildVisitCard(visit);
          },
        ),
      ],
    );
  }

  // ==================== CARTE VISITE ====================
  Widget _buildVisitCard(Map<String, dynamic> visit) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
          // En-tête de la carte
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      visit['restaurantName'],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      visit['date'],
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    visit['discount'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Détails de la visite
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildVisitDetail('Montant', visit['amount']),
                _buildVisitDetail('Économisé', visit['saved']),
                _buildVisitDetail('Points', visit['points']),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== DÉTAIL VISITE ====================
  Widget _buildVisitDetail(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: value.startsWith('+') ? Colors.green : Colors.black,
          ),
        ),
      ],
    );
  }

  // ==================== ONGLET RÉCOMPENSES ====================
  Widget _buildRewardsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Statistiques en haut
          _buildRewardsStatsHeader(),
          const SizedBox(height: 24),
          
          // Liste des récompenses
          _buildRewardsList(),
        ],
      ),
    );
  }

  // ==================== STATISTIQUES RÉCOMPENSES ====================
  Widget _buildRewardsStatsHeader() {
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
          Expanded(
            child: _buildStatItem(
              '600DA',
              'Économies',
              Icons.savings_outlined,
              Colors.green,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _buildStatItem(
              '3',
              'Points gagnés',
              Icons.stars_outlined,
              Colors.amber,
            ),
          ),
        ],
      ),
    );
  }

  // ==================== LISTE DES RÉCOMPENSES ====================
  Widget _buildRewardsList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Historique des récompenses',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: rewardHistory.length,
          itemBuilder: (context, index) {
            final reward = rewardHistory[index];
            return _buildRewardCard(reward);
          },
        ),
      ],
    );
  }

  // ==================== CARTE RÉCOMPENSE ====================
  Widget _buildRewardCard(Map<String, dynamic> reward) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
          // En-tête de la carte
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: reward['isExpired'] ? Colors.grey.withOpacity(0.2) : AppColors.primary.withOpacity(0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        reward['rewardName'],
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: reward['isExpired'] ? Colors.grey : Colors.black,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        reward['restaurantName'],
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: reward['isExpired'] ? Colors.grey : AppColors.primary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    reward['status'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Date de la récompense
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Icon(
                  Icons.calendar_today_outlined,
                  size: 16,
                  color: Colors.grey,
                ),
                const SizedBox(width: 8),
                Text(
                  reward['date'],
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}