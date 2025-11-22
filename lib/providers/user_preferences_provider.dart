import 'package:flutter/foundation.dart';
import '../models/quiz_models.dart';

class UserPreferencesProvider extends ChangeNotifier {
  UserPreferences? _preferences;
  DateTime? _lastQuizDate;

  UserPreferences? get preferences => _preferences;
  DateTime? get lastQuizDate => _lastQuizDate;
  
  bool get hasPreferences => _preferences != null;

  void savePreferences(UserPreferences preferences) {
    _preferences = preferences;
    _lastQuizDate = DateTime.now();
    notifyListeners();
  }

  void clearPreferences() {
    _preferences = null;
    _lastQuizDate = null;
    notifyListeners();
  }

  // Get top category from preferences
  String? getTopCategory() {
    if (_preferences == null) return null;
    
    final scores = _preferences!.categoryScores;
    if (scores.isEmpty) return null;
    
    var sortedEntries = scores.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    
    return sortedEntries.first.key;
  }

  // Check if user has specific tag
  bool hasTag(String tag) {
    if (_preferences == null) return false;
    return _preferences!.tags.contains(tag);
  }
}
