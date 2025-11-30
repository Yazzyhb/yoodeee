import 'package:flutter/foundation.dart';

class PointsService with ChangeNotifier {
  int _points = 0;
  
  // Codes des restaurants (vous pouvez les changer)
  final Map<String, String> _restaurantCodes = {
    '4321': 'Café Aroma',
    '8765': 'Burger Street', 
    '8888': 'Walcake',
    '0002': 'Restaurant Traditionnel',
    '3333': 'Fast Food',
    '2222': 'Coffee Shop',
  };

  // Codes déjà utilisés (pour éviter la triche)
  final Set<String> _usedCodes = {};

  int get points => _points;

  // Valider un code et ajouter un point si valide
  CodeValidationResult validateCode(String code) {
    // Vérifier la longueur
    if (code.length != 4) {
      return CodeValidationResult(
        isValid: false,
        message: 'Le code doit contenir 4 chiffres',
      );
    }

    // Vérifier que ce sont des chiffres
    if (!RegExp(r'^\d{4}$').hasMatch(code)) {
      return CodeValidationResult(
        isValid: false,
        message: 'Le code doit contenir uniquement des chiffres',
      );
    }

    // Vérifier si le code a déjà été utilisé
    if (_usedCodes.contains(code)) {
      return CodeValidationResult(
        isValid: false,
        message: 'Ce code a déjà été utilisé',
      );
    }

    // Vérifier si le code existe dans la liste
    final restaurantName = _restaurantCodes[code];
    if (restaurantName != null) {
      // Marquer le code comme utilisé
      _usedCodes.add(code);
      // Ajouter le point
      _points += 1;
      notifyListeners();
      
      return CodeValidationResult(
        isValid: true,
        message: 'Code validé ! +1 point',
        restaurantName: restaurantName,
      );
    } else {
      return CodeValidationResult(
        isValid: false,
        message: 'Code invalide',
      );
    }
  }

  void incrementPoints() {
    _points += 1;
    notifyListeners();
  }

  void usePoints(int pointsToUse) {
    if (_points >= pointsToUse) {
      _points -= pointsToUse;
      notifyListeners();
    }
  }

  // Méthode pour réinitialiser (optionnel, pour les tests)
  void resetPoints() {
    _points = 0;
    _usedCodes.clear();
    notifyListeners();
  }

  // Getter pour voir les codes disponibles (pour le debug)
  Map<String, String> get availableCodes => Map.from(_restaurantCodes);
}

// Classe pour retourner le résultat de la validation
class CodeValidationResult {
  final bool isValid;
  final String message;
  final String? restaurantName;

  CodeValidationResult({
    required this.isValid,
    required this.message,
    this.restaurantName,
  });
}
