// points_service.dart
import 'package:flutter/foundation.dart';

class PointsService with ChangeNotifier {
  int _points = 3; // Points initiaux

  int get points => _points;

  void incrementPoints() {
    _points += 1;
    notifyListeners(); // Notifie tous les écouteurs du changement
  }

  void usePoints(int pointsToUse) {
    if (_points >= pointsToUse) {
      _points -= pointsToUse;
      notifyListeners();
    }
  }
}