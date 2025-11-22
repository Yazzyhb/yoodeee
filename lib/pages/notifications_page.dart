import 'package:flutter/material.dart';
import '../utils/constants.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  // Données fictives pour les notifications
  final List<Map<String, dynamic>> notifications = const [
    {
      'id': 1,
      'title': 'Nouvelle offre spéciale !',
      'message': 'Profitez de -30% sur toutes les pizzas chez Pizza Palace',
      'time': 'Il y a 5 min',
      'type': 'offer',
      'isRead': false,
      'icon': Icons.local_offer,
      'color': Colors.orange,
    },
    {
      'id': 2,
      'title': 'Points gagnés',
      'message': 'Vous avez gagné 10 points pour votre visite chez Burger House',
      'time': 'Il y a 1 heure',
      'type': 'points',
      'isRead': false,
      'icon': Icons.stars,
      'color': Colors.amber,
    },
    {
      'id': 3,
      'title': 'Rappel de réservation',
      'message': 'Votre réservation chez Sushi Zen est dans 2 heures',
      'time': 'Il y a 3 heures',
      'type': 'reminder',
      'isRead': true,
      'icon': Icons.access_time,
      'color': Colors.blue,
    },
    {
      'id': 4,
      'title': 'Nouveau restaurant',
      'message': 'Découvrez le nouveau café "Coffee Corner" près de chez vous',
      'time': 'Hier',
      'type': 'new_restaurant',
      'isRead': true,
      'icon': Icons.restaurant,
      'color': Colors.green,
    },
    {
      'id': 5,
      'title': 'Offre expirante',
      'message': 'Votre offre -25% chez Pasta Factory expire dans 24h',
      'time': 'Il y a 2 jours',
      'type': 'expiring',
      'isRead': true,
      'icon': Icons.timer,
      'color': Colors.red,
    },
    {
      'id': 6,
      'title': 'Félicitations !',
      'message': 'Vous avez débloqué le badge "Food Explorer"',
      'time': 'Il y a 3 jours',
      'type': 'badge',
      'isRead': true,
      'icon': Icons.emoji_events,
      'color': Colors.purple,
    },
  ];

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
          'Notifications',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              _handleMenuSelection(value, context);
            },
            itemBuilder: (BuildContext context) => [
              const PopupMenuItem(
                value: 'mark_all_read',
                child: Text('Tout marquer comme lu'),
              ),
              const PopupMenuItem(
                value: 'clear_all',
                child: Text('Tout effacer'),
              ),
              const PopupMenuItem(
                value: 'settings',
                child: Text('Paramètres notifications'),
              ),
            ],
            icon: const Icon(Icons.more_vert, color: Colors.black),
          ),
        ],
      ),
      body: notifications.isEmpty
          ? _buildEmptyState()
          : _buildNotificationsList(context),
    );
  }

  // ==================== ÉTAT VIDE ====================
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_off_outlined,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 20),
          Text(
            'Aucune notification',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Vous serez notifié quand vous aurez\nde nouvelles offres ou messages',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== LISTE DES NOTIFICATIONS ====================
  Widget _buildNotificationsList(BuildContext context) {
    final unreadNotifications = notifications.where((n) => !n['isRead']).toList();
    final readNotifications = notifications.where((n) => n['isRead']).toList();

    return Column(
      children: [
        // En-tête avec compteur
        if (unreadNotifications.isNotEmpty) _buildHeader(unreadNotifications.length, context),
        
        // Liste des notifications
        Expanded(
          child: ListView(
            children: [
              if (unreadNotifications.isNotEmpty) ...[
                _buildSectionHeader('Nouveaux'),
                ...unreadNotifications.map((notification) => 
                  _buildNotificationCard(notification, context)
                ).toList(),
              ],
              
              if (readNotifications.isNotEmpty) ...[
                _buildSectionHeader('Plus anciens'),
                ...readNotifications.map((notification) => 
                  _buildNotificationCard(notification, context)
                ).toList(),
              ],
            ],
          ),
        ),
      ],
    );
  }

  // ==================== EN-TÊTE AVEC COMPTEUR ====================
  Widget _buildHeader(int unreadCount, BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      color: AppColors.primary.withOpacity(0.1),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$unreadCount notification${unreadCount > 1 ? 's' : ''} non lue${unreadCount > 1 ? 's' : ''}',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          TextButton(
            onPressed: () {
              _markAllAsRead(context);
            },
            child: const Text(
              'Tout marquer comme lu',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==================== EN-TÊTE DE SECTION ====================
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
        ),
      ),
    );
  }

  // ==================== CARTE NOTIFICATION ====================
  Widget _buildNotificationCard(Map<String, dynamic> notification, BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: !notification['isRead'] 
            ? Border.all(color: AppColors.primary.withOpacity(0.3), width: 1)
            : null,
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: notification['color'].withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            notification['icon'],
            color: notification['color'],
            size: 20,
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    notification['title'],
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: notification['isRead'] ? FontWeight.normal : FontWeight.bold,
                      color: notification['isRead'] ? Colors.grey[700] : Colors.black,
                    ),
                  ),
                ),
                if (!notification['isRead']) 
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              notification['message'],
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              notification['time'],
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
        onTap: () {
          _showNotificationDetails(notification, context);
        },
      ),
    );
  }

  // ==================== DÉTAILS DE LA NOTIFICATION ====================
  void _showNotificationDetails(Map<String, dynamic> notification, BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: notification['color'].withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  notification['icon'],
                  color: notification['color'],
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(notification['title']),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                notification['message'],
                style: const TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 16),
              Text(
                'Reçu : ${notification['time']}',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Fermer'),
            ),
            if (!notification['isRead'])
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  _markAsRead(notification['id'], context);
                },
                child: const Text('Marquer comme lu'),
              ),
          ],
        );
      },
    );
  }

  // ==================== GESTION DES ACTIONS ====================
  void _handleMenuSelection(String value, BuildContext context) {
    switch (value) {
      case 'mark_all_read':
        _markAllAsRead(context);
        break;
      case 'clear_all':
        _clearAllNotifications(context);
        break;
      case 'settings':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Ouverture des paramètres notifications")),
        );
        break;
    }
  }

  void _markAllAsRead(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Toutes les notifications marquées comme lues")),
    );
  }

  void _markAsRead(int notificationId, BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Notification #$notificationId marquée comme lue")),
    );
  }

  void _clearAllNotifications(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Effacer toutes les notifications'),
          content: const Text('Êtes-vous sûr de vouloir effacer toutes les notifications ?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Toutes les notifications ont été effacées")),
                );
              },
              child: const Text(
                'Effacer',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }
}