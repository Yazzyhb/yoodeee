// ============================================
// IMPORTS
// ============================================
import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../models/quiz_models.dart';
import '../models/restaurant_model.dart';
import '../data/restaurant_data.dart';

// ============================================
// RESTAURANT RECOMMENDATIONS PAGE
// ============================================
// This page shows personalized restaurant recommendations based on quiz results
//
// HOW IT WORKS:
// 1. Receives user preferences from quiz results
// 2. Scores each restaurant using:
//    - Category matching (×5 weight)
//    - Tag matching (×3 weight per tag)
// 3. Sorts restaurants by score (highest first)
// 4. Displays as cards with top 3 getting special badges
//
// RECEIVES FROM PREVIOUS PAGE:
// - preferences: UserPreferences object with scores and tags

class RestaurantRecommendationsPage extends StatefulWidget {
  // User's preferences from quiz
  final UserPreferences preferences;

  const RestaurantRecommendationsPage({
    super.key,
    required this.preferences,
  });

  @override
  State<RestaurantRecommendationsPage> createState() =>
      _RestaurantRecommendationsPageState();
}

// ============================================
// RESTAURANT RECOMMENDATIONS PAGE STATE
// ============================================
class _RestaurantRecommendationsPageState
    extends State<RestaurantRecommendationsPage> {
  // List of restaurants sorted by recommendation score
  late List<Restaurant> recommendedRestaurants;

  // ============================================
  // INIT STATE - RUNS ONCE WHEN PAGE LOADS
  // ============================================
  @override
  void initState() {
    super.initState();
    _calculateRecommendations();  // Score and sort restaurants
  }

  // ============================================
  // CALCULATE RECOMMENDATIONS
  // ============================================
  // Scores each restaurant based on how well it matches user preferences
  //
  // SCORING ALGORITHM:
  // 1. Category Score: (user's category score) × 5
  //    Example: If user scored 10 for "coffee_shop" and restaurant is a coffee_shop,
  //             restaurant gets 10 × 5 = 50 points
  //
  // 2. Tag Matching: +3 points for each matching tag
  //    Example: If user has tags ["sweet", "cheap"] and restaurant has ["sweet", "dessert"],
  //             restaurant gets 3 points (1 matching tag)
  //
  // WHY THESE WEIGHTS?
  // - Category (×5) is more important than tags (×3)
  // - Ensures budget and meal type preferences are prioritized
  // - Tags provide fine-tuning for similar-scored restaurants
  void _calculateRecommendations() {
    // Get all restaurants from mock data
    final allRestaurants = RestaurantData.getAllRestaurants();
    
    // Get user's category scores from quiz
    final scores = widget.preferences.categoryScores;
    
    // Convert user's tags to a Set for faster lookup
    // Set is like a list but checking "contains" is much faster
    final userTags = widget.preferences.tags.toSet();

    // Will store each restaurant with its calculated score
    List<MapEntry<Restaurant, int>> restaurantScores = [];

    // Loop through each restaurant and calculate its score
    for (var restaurant in allRestaurants) {
      int score = 0;

      // ============================================
      // STEP 1: Add category score (×5 weight)
      // ============================================
      // Get user's score for this restaurant's category
      // "?? 0" means if category doesn't exist in scores, use 0
      // Multiply by 5 to give category matching high importance
      score += (scores[restaurant.category] ?? 0) * 5;

      // ============================================
      // STEP 2: Add tag matching score (×3 per tag)
      // ============================================
      // Check each restaurant tag against user's tags
      for (var tag in restaurant.tags) {
        if (userTags.contains(tag)) {
          score += 3;  // +3 points for each matching tag
        }
      }

      // Store restaurant with its score
      restaurantScores.add(MapEntry(restaurant, score));
    }

    // ============================================
    // STEP 3: Sort by score (highest first)
    // ============================================
    restaurantScores.sort((a, b) => b.value.compareTo(a.value));

    // ============================================
    // STEP 4: Update state with sorted list
    // ============================================
    setState(() {
      // Extract just the restaurants (without scores) into a list
      recommendedRestaurants =
          restaurantScores.map((entry) => entry.key).toList();
    });
  }

  // ============================================
  // BUILD METHOD - CREATES THE UI
  // ============================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),                    // Orange header
            Expanded(
              child: SingleChildScrollView(    // Scrollable list
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTitle(),             // "Pour toi" title
                    const SizedBox(height: 24),
                    _buildRestaurantList(),    // List of restaurant cards
                  ],
                ),
              ),
            ),
            _buildBottomButton(),              // "Retour à l'accueil" button
          ],
        ),
      ),
    );
  }

  // ============================================
  // BUILD HEADER
  // ============================================
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          const Text(
            'Recommandations',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  // ============================================
  // BUILD TITLE
  // ============================================
  Widget _buildTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.star, color: Colors.amber, size: 28),
            const SizedBox(width: 8),
            Text(
              'Pour toi',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Basé sur tes préférences',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  // ============================================
  // BUILD RESTAURANT LIST
  // ============================================
  // Creates a card for each restaurant
  Widget _buildRestaurantList() {
    return Column(
      // asMap() converts list to map with indices: {0: restaurant1, 1: restaurant2, ...}
      // This lets us know the position (rank) of each restaurant
      children: recommendedRestaurants.asMap().entries.map((entry) {
        final index = entry.key;           // Position in list (0, 1, 2, ...)
        final restaurant = entry.value;    // The restaurant object
        final isTopThree = index < 3;      // First 3 get special badge

        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _buildRestaurantCard(restaurant, index + 1, isTopThree),
        );
      }).toList(),
    );
  }

  // ============================================
  // BUILD RESTAURANT CARD
  // ============================================
  // Creates one restaurant card with image, info, and rating
  Widget _buildRestaurantCard(
      Restaurant restaurant, int rank, bool isTopThree) {
    
    // ============================================
    // SELECT ICON BASED ON IMAGE NAME
    // ============================================
    // If image file doesn't exist, we show an icon instead
    // This maps image names to Material Icons
    IconData iconData;
    switch (restaurant.image) {
      case 'pizza':
        iconData = Icons.local_pizza;
        break;
      case 'coffee':
        iconData = Icons.coffee;
        break;
      case 'salad':
        iconData = Icons.restaurant;
        break;
      case 'pastry':
        iconData = Icons.cake;
        break;
      case 'traditional':
        iconData = Icons.soup_kitchen;
        break;
      case 'dinner':
        iconData = Icons.dinner_dining;
        break;
      default:
        iconData = Icons.fastfood;
    }

    // ============================================
    // BUILD THE CARD
    // ============================================
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        // Top 3 restaurants get orange border
        border: isTopThree
            ? Border.all(color: AppColors.primary, width: 2)
            : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              // ============================================
              // RESTAURANT IMAGE
              // ============================================
              Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[200],  // Background color
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: ClipRRect(  // Clips image to rounded corners
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  child: Image.asset(
                    'assets/images/food/${restaurant.image}.jpg',
                    fit: BoxFit.cover,  // Fill the space, crop if needed
                    // errorBuilder: Called if image file doesn't exist
                    errorBuilder: (context, error, stackTrace) {
                      // Show icon instead of image
                      return Center(
                        child: Icon(
                          iconData,
                          size: 70,
                          color: Colors.grey[400],
                        ),
                      );
                    },
                  ),
                ),
              ),
              // ============================================
              // TOP RANK BADGE (only for top 3)
              // ============================================
              if (isTopThree)
                Positioned(  // Positioned inside Stack
                  top: 12,
                  left: 12,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.primary,  // Orange background
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.star, color: Colors.white, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          'Top $rank',  // "Top 1", "Top 2", "Top 3"
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              // ============================================
              // DISCOUNT BADGE (top right)
              // ============================================
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.red,  // Red background for discount
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    restaurant.discount,  // Example: "-20%"
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          // ============================================
          // RESTAURANT INFO SECTION
          // ============================================
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Restaurant business name
                          Text(
                            restaurant.restaurantName,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 4),
                          // Dish/item name
                          Text(
                            restaurant.name,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Rating badge (if restaurant has rating)
                    if (restaurant.rating != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.amber[50],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.star,
                              size: 16,
                              color: Colors.amber[700],
                            ),
                            const SizedBox(width: 4),
                            Text(
                              restaurant.rating.toString(),  // Example: "4.5"
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.amber[900],
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                // ============================================
                // ADDRESS AND DISTANCE ROW
                // ============================================
                Row(
                  children: [
                    Icon(
                      Icons.location_on,
                      size: 16,
                      color: Colors.grey[600],
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        restaurant.address,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,  // "..." if too long
                      ),
                    ),
                    // Show distance if available
                    if (restaurant.distance != null) ...[
                      const SizedBox(width: 8),
                      Text(
                        restaurant.distance!,  // Example: "1.2 km"
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 8),
                // Description text
                Text(
                  restaurant.description,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[600],
                  ),
                  maxLines: 2,                      // Show max 2 lines
                  overflow: TextOverflow.ellipsis,  // "..." if too long
                ),
                const SizedBox(height: 12),
                // ============================================
                // PRICE AND FAVORITE ICON ROW
                // ============================================
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Price
                    Text(
                      restaurant.price,  // Example: "350 DA"
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    // Favorite icon (not functional yet, just for UI)
                    Icon(
                      Icons.favorite_border,
                      color: Colors.grey[400],
                      size: 24,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================
  // BUILD BOTTOM BUTTON
  // ============================================
  // "Retour à l'accueil" button that goes back to home page
  Widget _buildBottomButton() {
    return Container(
      padding: const EdgeInsets.all(20),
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
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            // ============================================
            // NAVIGATE BACK TO HOME PAGE
            // ============================================
            // We need to pop 3 pages:
            // 1. RestaurantRecommendationsPage (current)
            // 2. QuizResultPage
            // 3. QuizPage
            // This brings us back to HomePage
            int count = 0;
            Navigator.of(context).popUntil((route) {
              return count++ >= 3;  // Stop after popping 3 times
            });
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text(
            'Retour à l\'accueil',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
