// ============================================
// IMPORTS
// ============================================
import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../models/quiz_models.dart';
import '../data/quiz_data.dart';
import 'restaurant_recommendations_page.dart';

// ============================================
// QUIZ RESULT PAGE
// ============================================
// This page shows the results after user completes the quiz
// Displays:
// - Top 3 recommended restaurant categories
// - All category scores with progress bars
// - User's preference tags
// - Buttons to view restaurants or retake quiz
//
// RECEIVES FROM PREVIOUS PAGE:
// - userAnswers: Map of question IDs to selected option IDs
// - questions: List of all quiz questions

class QuizResultPage extends StatefulWidget {
  // Data passed from QuizPage
  final Map<String, String> userAnswers;  // User's selected answers
  final List<QuizQuestion> questions;     // All quiz questions

  const QuizResultPage({
    super.key,
    required this.userAnswers,
    required this.questions,
  });

  @override
  State<QuizResultPage> createState() => _QuizResultPageState();
}

// ============================================
// QUIZ RESULT PAGE STATE
// ============================================
class _QuizResultPageState extends State<QuizResultPage> {
  // "late" means: "I'll initialize this soon, but not right now"
  // We initialize these in initState() method
  late UserPreferences preferences;      // Calculated user preferences
  late Map<String, int> categoryScores;  // Scores for each category

  // ============================================
  // INIT STATE - RUNS ONCE WHEN PAGE LOADS
  // ============================================
  @override
  void initState() {
    super.initState();
    _calculateResults();  // Calculate scores from user's answers
  }

  // ============================================
  // CALCULATE RESULTS
  // ============================================
  // Takes user's answers and calculates:
  // 1. Total score for each restaurant category
  // 2. All preference tags from selected options
  //
  // EXAMPLE:
  // If user selected:
  // - Q1: Sweet (coffee_shop: 3, patisserie: 3)
  // - Q2: Low budget (fast_food: 3, snack: 3)
  // Result: {coffee_shop: 3, patisserie: 3, fast_food: 3, snack: 3}
  void _calculateResults() {
    // Will store total points for each category
    Map<String, int> scores = {};
    
    // Will store all tags from selected options
    List<String> allTags = [];

    // Loop through each question
    for (var question in widget.questions) {
      // Get the option ID user selected for this question
      // "widget." accesses data passed from previous page
      final answerId = widget.userAnswers[question.id];
      
      if (answerId != null) {
        // Find the full option object that matches the selected ID
        final selectedOption = question.options.firstWhere(
          (opt) => opt.id == answerId,
        );

        // Collect all tags from this option
        allTags.addAll(selectedOption.tags);

        // Add scores from this option to our totals
        selectedOption.scores.forEach((category, points) {
          scores[category] = (scores[category] ?? 0) + points;
        });
      }
    }

    // Update state with calculated results
    setState(() {
      categoryScores = scores;
      preferences = UserPreferences(
        answers: widget.userAnswers.map((key, value) => MapEntry(key, [value])),
        categoryScores: scores,
        tags: allTags,
      );
    });
  }

  // ============================================
  // GET TOP 3 CATEGORIES
  // ============================================
  // Returns the 3 categories with highest scores
  // Example: If scores are {coffee_shop: 10, restaurant: 5, snack: 3, fast_food: 2}
  // Returns: [coffee_shop: 10, restaurant: 5, snack: 3]
  List<MapEntry<String, int>> _getTopCategories() {
    // Convert scores map to list and sort by score (highest first)
    var sortedEntries = categoryScores.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));  // Descending order
    
    // Take only the first 3 entries
    return sortedEntries.take(3).toList();
  }

  // ============================================
  // BUILD METHOD - CREATES THE UI
  // ============================================
  @override
  Widget build(BuildContext context) {
    // Get the top 3 categories to display
    final topCategories = _getTopCategories();

    // ============================================
    // BUILD THE SCREEN LAYOUT
    // ============================================
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),                              // Orange header
            Expanded(
              child: SingleChildScrollView(              // Scrollable content
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSuccessIcon(),                 // Green checkmark icon
                    const SizedBox(height: 24),
                    _buildTitle(),                       // "Suggestions personnalisées"
                    const SizedBox(height: 32),
                    _buildTopRecommendations(topCategories),  // Top 3 categories
                    const SizedBox(height: 24),
                    _buildAllScores(),                   // All scores with bars
                    const SizedBox(height: 24),
                    _buildTags(),                        // User's preference tags
                  ],
                ),
              ),
            ),
            _buildBottomButtons(),                       // Action buttons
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
            icon: const Icon(Icons.close, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          const Text(
            'Tes Résultats',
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
  // BUILD SUCCESS ICON
  // ============================================
  // Green checkmark in a circle
  Widget _buildSuccessIcon() {
    return Center(
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          color: Colors.green[50],
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.check_circle,
          size: 60,
          color: Colors.green[400],
        ),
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
        Text(
          'Suggestions personnalisées',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Basées sur tes préférences',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  // ============================================
  // BUILD TOP RECOMMENDATIONS
  // ============================================
  // Shows the top 3 recommended categories with rankings
  Widget _buildTopRecommendations(List<MapEntry<String, int>> topCategories) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.star, color: Colors.amber, size: 24),
            const SizedBox(width: 8),
            Text(
              'Top 3 pour toi',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ...topCategories.asMap().entries.map((entry) {
          final index = entry.key;
          final category = entry.value;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _buildRecommendationCard(
              index + 1,
              QuizData.getCategoryNames()[category.key] ?? category.key,
              category.value,
            ),
          );
        }).toList(),
      ],
    );
  }

  // ============================================
  // BUILD RECOMMENDATION CARD
  // ============================================
  // Creates one card showing a recommended category with its rank and match percentage
  Widget _buildRecommendationCard(int rank, String categoryName, int score) {
    // Find the highest score to calculate percentage
    // reduce() combines all values using the function: keep the larger of two values
    final maxScore = categoryScores.values.reduce((a, b) => a > b ? a : b);
    
    // Calculate match percentage (0-100)
    // Example: score=8, maxScore=10 → (8/10 * 100) = 80%
    final percentage = (score / maxScore * 100).toInt();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: rank == 1 ? AppColors.primary : Colors.grey[300]!,
          width: rank == 1 ? 2 : 1,
        ),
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
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: rank == 1
                  ? AppColors.primary
                  : rank == 2
                      ? Colors.orange[300]
                      : Colors.grey[400],
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '$rank',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  categoryName,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Match: $percentage%',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward_ios,
            color: Colors.grey[400],
            size: 16,
          ),
        ],
      ),
    );
  }

  // ============================================
  // BUILD ALL SCORES
  // ============================================
  // Shows all category scores with progress bars
  Widget _buildAllScores() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tous les résultats',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 16),
        // "..." spreads the list items into the parent list
        // Maps each score entry to a widget
        ...categoryScores.entries.map((entry) {
          // Get human-readable category name
          final categoryName =
              QuizData.getCategoryNames()[entry.key] ?? entry.key;
          
          // Find max score for percentage calculation
          final maxScore =
              categoryScores.values.reduce((a, b) => a > b ? a : b);
          
          // Calculate percentage (0.0 to 1.0 for progress bar)
          final percentage = entry.value / maxScore;

          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      categoryName,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      '${entry.value} pts',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: percentage,
                    backgroundColor: Colors.grey[200],
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColors.primary.withOpacity(0.7),
                    ),
                    minHeight: 8,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ],
    );
  }

  // ============================================
  // BUILD TAGS
  // ============================================
  // Shows all user's preference tags as small rounded badges
  Widget _buildTags() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tes préférences',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
        // Wrap automatically arranges items in rows, wrapping to next line when needed
        Wrap(
          spacing: 8,      // Horizontal space between tags
          runSpacing: 8,   // Vertical space between rows
          // toSet() removes duplicate tags
          children: preferences.tags.toSet().map((tag) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                tag,
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // ============================================
  // BUILD BOTTOM BUTTONS
  // ============================================
  // Two buttons: "Voir les restaurants" and "Refaire le quiz"
  Widget _buildBottomButtons() {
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
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                // Navigate to restaurant recommendations page
                // Pass the calculated preferences so it can recommend restaurants
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => RestaurantRecommendationsPage(
                      preferences: preferences,
                    ),
                  ),
                );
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
                'Voir les restaurants',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                // Go back to quiz page (user can retake quiz)
                Navigator.pop(context);
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: BorderSide(color: AppColors.primary),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Refaire le quiz',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
