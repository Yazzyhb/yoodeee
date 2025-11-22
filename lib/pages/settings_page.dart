import 'package:flutter/material.dart';
import '../utils/constants.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  // États pour les paramètres de notifications
  bool _pushNotifications = true;
  bool _newOffersNotifications = true;
  bool _pointsNotifications = true;
  
  // États pour le mode sombre
  bool _darkMode = false;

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
          'Paramètres',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ==================== SECTION NOTIFICATIONS ====================
            buildSectionHeader('Notifications'),
            buildNotificationSettings(context),
            
            const SizedBox(height: 30),
            
            // ==================== SECTION APPAREANCE ====================
            buildSectionHeader('Apparence'),
            buildAppearanceSettings(context),
            
            const SizedBox(height: 30),
            
            // ==================== SECTION CONFIDENTIALITÉ ====================
            buildSectionHeader('Confidentialité et sécurité'),
            buildPrivacySettings(context),
            
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // ==================== SECTION HEADER ====================
  Widget buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16, left: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  // ==================== NOTIFICATION SETTINGS ====================
  Widget buildNotificationSettings(BuildContext context) {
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
          buildSettingSwitch(
            title: 'Notifications push',
            subtitle: 'Recevoir des notifications',
            value: _pushNotifications,
            onChanged: (value) {
              setState(() {
                _pushNotifications = value;
              });
              _handlePushNotificationsChange(value, context);
            },
          ),
          buildDivider(),
          buildSettingSwitch(
            title: 'Nouvelles offres',
            subtitle: 'Notifications pour les offres',
            value: _newOffersNotifications,
            onChanged: (value) {
              setState(() {
                _newOffersNotifications = value;
              });
              _handleNewOffersChange(value, context);
            },
          ),
          buildDivider(),
          buildSettingSwitch(
            title: 'Points et récompenses',
            subtitle: 'Mises à jour de points',
            value: _pointsNotifications,
            onChanged: (value) {
              setState(() {
                _pointsNotifications = value;
              });
              _handlePointsNotificationsChange(value, context);
            },
          ),
        ],
      ),
    );
  }

  // ==================== APPEARANCE SETTINGS ====================
  Widget buildAppearanceSettings(BuildContext context) {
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
          buildSettingSwitch(
            title: 'Mode sombre',
            subtitle: 'Thème de l\'application',
            value: _darkMode,
            onChanged: (value) {
              setState(() {
                _darkMode = value;
              });
              _handleDarkModeChange(value, context);
            },
          ),
          buildDivider(),
          buildSettingOption(
            title: 'Français',
            subtitle: 'Langue',
            icon: Icons.language,
            onTap: () {
              showLanguageDialog(context);
            },
          ),
        ],
      ),
    );
  }

  // ==================== PRIVACY SETTINGS ====================
  Widget buildPrivacySettings(BuildContext context) {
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
          buildSettingOption(
            title: 'Modifier le mot de passe',
            subtitle: 'Sécurité du compte',
            icon: Icons.lock_outline,
            onTap: () {
              _showChangePasswordDialog(context);
            },
          ),
          buildDivider(),
          buildSettingOption(
            title: 'Données personnelles',
            subtitle: 'Gérer vos données',
            icon: Icons.person_outline,
            onTap: () {
              _showPersonalDataDialog(context);
            },
          ),
        ],
      ),
    );
  }

  // ==================== SETTING SWITCH ====================
  Widget buildSettingSwitch({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 14,
          color: Colors.grey[600],
        ),
      ),
      trailing: Transform.scale(
        scale: 1.1,
        child: Switch(
          value: value,
          onChanged: onChanged,
          activeColor: AppColors.primary,
        ),
      ),
    );
  }

  // ==================== SETTING OPTION ====================
  Widget buildSettingOption({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          color: AppColors.primary,
          size: 22,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 14,
          color: Colors.grey[600],
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        color: Colors.grey,
        size: 16,
      ),
      onTap: onTap,
    );
  }

  // ==================== DIVIDER ====================
  Widget buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Divider(
        height: 1,
        color: Colors.grey[300],
      ),
    );
  }

  // ==================== GESTION DES NOTIFICATIONS PUSH ====================
  void _handlePushNotificationsChange(bool value, BuildContext context) {
    if (value) {
      showSnackBar(context, '🔔 Notifications push activées');
      // Ici vous pouvez ajouter la logique pour activer les notifications push
      // Par exemple: FirebaseMessaging.instance.subscribeToTopic('general');
    } else {
      showSnackBar(context, '🔕 Notifications push désactivées');
      // Ici vous pouvez ajouter la logique pour désactiver les notifications push
      // Par exemple: FirebaseMessaging.instance.unsubscribeFromTopic('general');
    }
    
    // Simulation d'un changement d'état dans les préférences
    _saveNotificationPreference('push_notifications', value);
  }

  // ==================== GESTION DES NOUVELLES OFFRES ====================
  void _handleNewOffersChange(bool value, BuildContext context) {
    if (value) {
      showSnackBar(context, '🎁 Notifications des nouvelles offres activées');
      // Logique pour s'abonner aux notifications d'offres
      // FirebaseMessaging.instance.subscribeToTopic('offers');
    } else {
      showSnackBar(context, '🚫 Notifications des nouvelles offres désactivées');
      // Logique pour se désabonner des notifications d'offres
      // FirebaseMessaging.instance.unsubscribeFromTopic('offers');
    }
    
    _saveNotificationPreference('new_offers', value);
  }

  // ==================== GESTION DES POINTS ET RÉCOMPENSES ====================
  void _handlePointsNotificationsChange(bool value, BuildContext context) {
    if (value) {
      showSnackBar(context, '⭐ Notifications des points activées');
      // Logique pour s'abonner aux notifications de points
      // FirebaseMessaging.instance.subscribeToTopic('points');
    } else {
      showSnackBar(context, '💫 Notifications des points désactivées');
      // Logique pour se désabonner des notifications de points
      // FirebaseMessaging.instance.unsubscribeFromTopic('points');
    }
    
    _saveNotificationPreference('points_notifications', value);
  }

  // ==================== GESTION DU MODE SOMBRE ====================
  void _handleDarkModeChange(bool value, BuildContext context) {
    if (value) {
      showSnackBar(context, '🌙 Mode sombre activé');
      // Ici vous pouvez implémenter la logique pour changer le thème
      // Provider.of<ThemeManager>(context, listen: false).toggleTheme(true);
    } else {
      showSnackBar(context, '☀️ Mode sombre désactivé');
      // Provider.of<ThemeManager>(context, listen: false).toggleTheme(false);
    }
    
    _saveAppearancePreference('dark_mode', value);
  }

  // ==================== SAUVEGARDE DES PRÉFÉRENCES ====================
  void _saveNotificationPreference(String key, bool value) {
    // Simulation de sauvegarde dans les préférences partagées
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // prefs.setBool(key, value);
    
    print('Préférence sauvegardée: $key = $value');
  }

  void _saveAppearancePreference(String key, bool value) {
    // Simulation de sauvegarde dans les préférences partagées
    print('Apparence sauvegardée: $key = $value');
  }

  // ==================== SNACKBAR HELPER ====================
  void showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.settings, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(20),
        backgroundColor: AppColors.primary,
      ),
    );
  }

  // ==================== DIALOGUE LANGUE ====================
  void showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Changer la langue'),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Sélectionnez votre langue préférée :'),
              SizedBox(height: 16),
              LanguageOption('Français', true),
              SizedBox(height: 12),
              LanguageOption('English', false),
              SizedBox(height: 12),
              LanguageOption('العربية', false),
            ],
          ),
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
                showSnackBar(context, '🌍 Langue changée avec succès');
              },
              child: const Text('Confirmer'),
            ),
          ],
        );
      },
    );
  }

  // ==================== DIALOGUE MODIFIER MOT DE PASSE ====================
  void _showChangePasswordDialog(BuildContext context) {
    final TextEditingController currentPasswordController = TextEditingController();
    final TextEditingController newPasswordController = TextEditingController();
    final TextEditingController confirmPasswordController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            bool obscureCurrent = true;
            bool obscureNew = true;
            bool obscureConfirm = true;

            return AlertDialog(
              title: const Text('Modifier le mot de passe'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: currentPasswordController,
                      obscureText: obscureCurrent,
                      decoration: InputDecoration(
                        labelText: 'Mot de passe actuel',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            obscureCurrent ? Icons.visibility : Icons.visibility_off,
                          ),
                          onPressed: () {
                            setState(() {
                              obscureCurrent = !obscureCurrent;
                            });
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: newPasswordController,
                      obscureText: obscureNew,
                      decoration: InputDecoration(
                        labelText: 'Nouveau mot de passe',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            obscureNew ? Icons.visibility : Icons.visibility_off,
                          ),
                          onPressed: () {
                            setState(() {
                              obscureNew = !obscureNew;
                            });
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: confirmPasswordController,
                      obscureText: obscureConfirm,
                      decoration: InputDecoration(
                        labelText: 'Confirmer le nouveau mot de passe',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            obscureConfirm ? Icons.visibility : Icons.visibility_off,
                          ),
                          onPressed: () {
                            setState(() {
                              obscureConfirm = !obscureConfirm;
                            });
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Le mot de passe doit contenir au moins 8 caractères, une majuscule et un chiffre.',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text('Annuler'),
                ),
                ElevatedButton(
                  onPressed: () {
                    _validateAndChangePassword(
                      context,
                      currentPasswordController.text,
                      newPasswordController.text,
                      confirmPasswordController.text,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Modifier'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // ==================== VALIDATION ET CHANGEMENT MOT DE PASSE ====================
  void _validateAndChangePassword(
    BuildContext context,
    String currentPassword,
    String newPassword,
    String confirmPassword,
  ) {
    if (currentPassword.isEmpty) {
      showSnackBar(context, 'Veuillez entrer votre mot de passe actuel');
      return;
    }

    if (newPassword.length < 8) {
      showSnackBar(context, 'Le nouveau mot de passe doit contenir au moins 8 caractères');
      return;
    }

    if (!RegExp(r'[A-Z]').hasMatch(newPassword)) {
      showSnackBar(context, 'Le mot de passe doit contenir au moins une majuscule');
      return;
    }

    if (!RegExp(r'[0-9]').hasMatch(newPassword)) {
      showSnackBar(context, 'Le mot de passe doit contenir au moins un chiffre');
      return;
    }

    if (newPassword != confirmPassword) {
      showSnackBar(context, 'Les mots de passe ne correspondent pas');
      return;
    }

    // Simulation de changement de mot de passe réussi
    Navigator.of(context).pop();
    showSnackBar(context, '✅ Mot de passe modifié avec succès');
  }

  // ==================== DIALOGUE DONNÉES PERSONNELLES ====================
  void _showPersonalDataDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Données personnelles'),
          content: const SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Gestion de vos données personnelles',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  '• Nom: Sara Benali\n'
                  '• Email: signi@gmail.com\n'
                  '• Statut: Étudiante\n'
                  '• Date d\'inscription: 15 Jan 2024\n'
                  '• Restaurants visités: 12\n'
                  '• Points accumulés: 0',
                  style: TextStyle(fontSize: 14),
                ),
                SizedBox(height: 16),
                Text(
                  'Vous pouvez exporter ou supprimer vos données personnelles.',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Fermer'),
            ),
            OutlinedButton(
              onPressed: () {
                _exportPersonalData(context);
              },
              child: const Text('Exporter'),
            ),
            TextButton(
              onPressed: () {
                _showDeleteDataConfirmation(context);
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
              ),
              child: const Text('Supprimer'),
            ),
          ],
        );
      },
    );
  }

  // ==================== EXPORTATION DES DONNÉES ====================
  void _exportPersonalData(BuildContext context) {
    Navigator.of(context).pop();
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Exporter les données'),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.download, size: 50, color: Colors.green),
              SizedBox(height: 16),
              Text('Vos données personnelles ont été exportées avec succès.'),
              SizedBox(height: 8),
              Text(
                'Un fichier PDF a été généré avec toutes vos informations.',
                style: TextStyle(fontSize: 12, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  // ==================== CONFIRMATION SUPPRESSION DONNÉES ====================
  void _showDeleteDataConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Supprimer les données'),
          content: const Text(
            'Êtes-vous sûr de vouloir supprimer toutes vos données personnelles ? '
            'Cette action est irréversible.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Fermer la confirmation
                Navigator.of(context).pop(); // Fermer le dialogue principal
                _deletePersonalData(context);
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
              ),
              child: const Text('Supprimer'),
            ),
          ],
        );
      },
    );
  }

  // ==================== SUPPRESSION DES DONNÉES ====================
  void _deletePersonalData(BuildContext context) {
    // Simulation de suppression des données
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Données supprimées'),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle, size: 50, color: Colors.green),
              SizedBox(height: 16),
              Text('Toutes vos données personnelles ont été supprimées avec succès.'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}

// ==================== OPTION LANGUE ====================
class LanguageOption extends StatelessWidget {
  final String language;
  final bool isSelected;

  const LanguageOption(this.language, this.isSelected, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isSelected ? AppColors.primary : Colors.grey[300]!,
        ),
      ),
      child: Row(
        children: [
          Icon(
            isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
            color: isSelected ? AppColors.primary : Colors.grey,
          ),
          const SizedBox(width: 12),
          Text(
            language,
            style: TextStyle(
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? AppColors.primary : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}