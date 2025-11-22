# 🔄 Provider State Management Guide

## What Was Implemented

Provider has been successfully integrated into your yOODEE app for global state management.

## Files Created/Modified

### 1. **New Files:**
- `lib/providers/user_preferences_provider.dart` - Provider for user preferences

### 2. **Modified Files:**
- `pubspec.yaml` - Added provider package
- `lib/main.dart` - Wrapped app with ChangeNotifierProvider
- `lib/pages/quiz_page.dart` - Saves preferences to provider

## How It Works

### Provider Setup (main.dart)
```dart
ChangeNotifierProvider(
  create: (_) => UserPreferencesProvider(),
  child: MaterialApp(...),
)
```
This makes `UserPreferencesProvider` available throughout the entire app.

### Saving Data (quiz_page.dart)
```dart
// When quiz finishes:
context.read<UserPreferencesProvider>().savePreferences(preferences);
```

### Reading Data (anywhere in app)
```dart
// Get preferences
final prefs = context.watch<UserPreferencesProvider>().preferences;

// Check if user has preferences
final hasPrefs = context.watch<UserPreferencesProvider>().hasPreferences;

// Get top category
final topCategory = context.read<UserPreferencesProvider>().getTopCategory();
```

## Available Methods

### UserPreferencesProvider Methods:

1. **`savePreferences(UserPreferences preferences)`**
   - Saves quiz results globally
   - Automatically notifies all listening widgets

2. **`clearPreferences()`**
   - Clears saved preferences
   - Useful for logout or reset

3. **`getTopCategory()`**
   - Returns user's highest scoring category
   - Returns null if no preferences

4. **`hasTag(String tag)`**
   - Checks if user has specific preference tag
   - Example: `hasTag('budget')` returns true/false

### Properties:

- **`preferences`** - UserPreferences object or null
- **`lastQuizDate`** - When quiz was last taken
- **`hasPreferences`** - Boolean, true if quiz completed

## Usage Examples

### Example 1: Show Personalized Badge on Home Page

```dart
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<UserPreferencesProvider>();
    
    return Scaffold(
      body: Column(
        children: [
          if (provider.hasPreferences)
            Container(
              padding: EdgeInsets.all(12),
              color: Colors.orange,
              child: Text('Recommandations basées sur vos préférences'),
            ),
          // Rest of home page
        ],
      ),
    );
  }
}
```

### Example 2: Filter Restaurants by Preferences

```dart
List<Restaurant> getRecommendedRestaurants(BuildContext context) {
  final provider = context.read<UserPreferencesProvider>();
  
  if (!provider.hasPreferences) {
    return RestaurantData.getAllRestaurants();
  }
  
  final topCategory = provider.getTopCategory();
  final allRestaurants = RestaurantData.getAllRestaurants();
  
  // Filter by top category
  return allRestaurants
      .where((r) => r.category == topCategory)
      .toList();
}
```

### Example 3: Show "Recommended for You" Badge

```dart
Widget _buildRestaurantCard(Restaurant restaurant, BuildContext context) {
  final provider = context.watch<UserPreferencesProvider>();
  final isRecommended = provider.hasPreferences && 
                        provider.getTopCategory() == restaurant.category;
  
  return Card(
    child: Column(
      children: [
        if (isRecommended)
          Container(
            color: Colors.green,
            child: Text('Recommandé pour vous'),
          ),
        // Rest of card
      ],
    ),
  );
}
```

### Example 4: Retake Quiz Button

```dart
ElevatedButton(
  onPressed: () {
    // Clear old preferences
    context.read<UserPreferencesProvider>().clearPreferences();
    
    // Navigate to quiz
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => QuizPage()),
    );
  },
  child: Text('Refaire le quiz'),
)
```

## Benefits of Provider

✅ **Global State** - Access preferences from any screen
✅ **Automatic Updates** - UI rebuilds when data changes
✅ **No Props Drilling** - Don't pass data through constructors
✅ **Clean Code** - Separation of business logic and UI
✅ **Easy Testing** - Can mock provider for tests

## Next Steps

### Recommended Enhancements:

1. **Persist Preferences** - Save to local storage
   ```dart
   // Add shared_preferences package
   // Save preferences to disk
   ```

2. **Add Favorites** - Let users save favorite restaurants
   ```dart
   class FavoritesProvider extends ChangeNotifier {
     Set<String> _favoriteIds = {};
     
     void toggleFavorite(String restaurantId) {
       if (_favoriteIds.contains(restaurantId)) {
         _favoriteIds.remove(restaurantId);
       } else {
         _favoriteIds.add(restaurantId);
       }
       notifyListeners();
     }
   }
   ```

3. **User Profile** - Store user info globally
   ```dart
   class UserProvider extends ChangeNotifier {
     String? _name;
     String? _university;
     
     void setUserInfo(String name, String university) {
       _name = name;
       _university = university;
       notifyListeners();
     }
   }
   ```

## Common Patterns

### Pattern 1: Read Once (No Rebuild)
```dart
// Use read() when you don't need to rebuild on changes
final provider = context.read<UserPreferencesProvider>();
provider.savePreferences(prefs);
```

### Pattern 2: Watch for Changes (Rebuild)
```dart
// Use watch() when you want to rebuild on changes
final hasPrefs = context.watch<UserPreferencesProvider>().hasPreferences;
```

### Pattern 3: Select Specific Value
```dart
// Only rebuild when specific value changes
final topCategory = context.select<UserPreferencesProvider, String?>(
  (provider) => provider.getTopCategory(),
);
```

## Testing

```dart
testWidgets('Shows personalized content when preferences exist', (tester) async {
  final provider = UserPreferencesProvider();
  provider.savePreferences(mockPreferences);
  
  await tester.pumpWidget(
    ChangeNotifierProvider.value(
      value: provider,
      child: MyApp(),
    ),
  );
  
  expect(find.text('Recommandé pour vous'), findsOneWidget);
});
```

## Troubleshooting

### Error: "Could not find the correct Provider"
**Solution:** Make sure ChangeNotifierProvider is above the widget trying to access it.

### Error: "setState() called after dispose()"
**Solution:** Use `if (mounted)` before calling notifyListeners().

### UI Not Updating
**Solution:** Use `context.watch()` instead of `context.read()` for reactive updates.

## Resources

- Provider Documentation: https://pub.dev/packages/provider
- Flutter State Management: https://docs.flutter.dev/data-and-backend/state-mgmt
- Provider Examples: https://github.com/rrousselGit/provider

---

**Your app now has professional state management! 🎉**

Run `flutter pub get` to install the provider package, then hot restart the app.
