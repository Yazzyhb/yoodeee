// This imports ChangeNotifier - a special Flutter class that helps us share data across the app
import 'package:flutter/foundation.dart';
// Import our quiz models to use UserPreferences class
import '../models/quiz_models.dart';

// ============================================
// WHAT IS A PROVIDER?
// ============================================
// Think of Provider as a "global storage box" that any page in your app can access.
// Instead of passing data from page to page manually, we store it here once,
// and any page can read it or update it.
//
// WHY USE IT?
// - When user completes quiz, we save their preferences here
// - HomePage, RestaurantPage, or any other page can read these preferences
// - If preferences change, all pages listening to this Provider get notified automatically
//
// EXAMPLE: Like a shared notebook in a classroom - anyone can read it or write in it

// ChangeNotifier = A class that can "notify" other widgets when data changes
class UserPreferencesProvider extends ChangeNotifier {
  
  // ============================================
  // PRIVATE VARIABLES (Data Storage)
  // ============================================
  // The underscore "_" means these are PRIVATE - only this class can modify them directly
  
  // Stores the user's quiz results (their food preferences)
  // "?" means it can be null (empty) if user hasn't taken quiz yet
  UserPreferences? _preferences;
  
  // Stores when the user last took the quiz
  DateTime? _lastQuizDate;

  // ============================================
  // GETTERS (Read-Only Access)
  // ============================================
  // These allow other pages to READ the data, but not change it directly
  // Think of them as "view-only windows" into our private data
  
  // Get the user's preferences (returns null if they haven't taken quiz)
  UserPreferences? get preferences => _preferences;
  
  // Get the date when user last took quiz
  DateTime? get lastQuizDate => _lastQuizDate;
  
  // Check if user has completed the quiz (true if preferences exist)
  bool get hasPreferences => _preferences != null;

  // ============================================
  // SAVE PREFERENCES
  // ============================================
  // Called when user finishes the quiz
  // This saves their answers and notifies all listening widgets
  void savePreferences(UserPreferences preferences) {
    // Store the preferences
    _preferences = preferences;
    
    // Record the current date/time
    _lastQuizDate = DateTime.now();
    
    // IMPORTANT: notifyListeners() tells all widgets using this Provider:
    // "Hey! The data changed, you should rebuild yourself with the new data"
    notifyListeners();
  }

  // ============================================
  // CLEAR PREFERENCES
  // ============================================
  // Reset everything (useful if user wants to retake quiz from scratch)
  void clearPreferences() {
    // Set everything back to null (empty)
    _preferences = null;
    _lastQuizDate = null;
    
    // Notify all listening widgets that data was cleared
    notifyListeners();
  }

  // ============================================
  // GET TOP CATEGORY
  // ============================================
  // Returns the user's highest-scoring food category
  // Example: If user scored highest in "coffee_shop", this returns "coffee_shop"
  String? getTopCategory() {
    // If no preferences saved yet, return null
    if (_preferences == null) return null;
    
    // Get the category scores (example: {"restaurant": 8, "fast_food": 5, "coffee_shop": 10})
    final scores = _preferences!.categoryScores;
    
    // If scores are empty, return null
    if (scores.isEmpty) return null;
    
    // Sort the scores from highest to lowest
    // ".." is called "cascade notation" - it lets us call sort() and still return the list
    var sortedEntries = scores.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value)); // b.value - a.value = descending order
    
    // Return the category name with the highest score
    return sortedEntries.first.key;
  }

  // ============================================
  // CHECK IF USER HAS SPECIFIC TAG
  // ============================================
  // Check if user's preferences include a specific tag
  // Example: hasTag("spicy") returns true if user likes spicy food
  bool hasTag(String tag) {
    // If no preferences, user doesn't have any tags
    if (_preferences == null) return false;
    
    // Check if the tag exists in user's tag list
    return _preferences!.tags.contains(tag);
  }
}
