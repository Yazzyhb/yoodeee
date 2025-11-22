import '../models/quiz_models.dart';

// ============================================
// QUIZ DATA FILE
// ============================================
// This file contains all the ACTUAL quiz questions and their options
// Think of this as the "database" of quiz content
//
// WHY SEPARATE FILE?
// - Keeps quiz content separate from quiz logic
// - Easy to update questions without touching other code
// - Easy to replace with real API calls later
//
// CURRENT: Hardcoded data (mock data)
// FUTURE: Replace with API calls to backend server

class QuizData {

  // ============================================
  // GET ALL QUIZ QUESTIONS
  // ============================================
  // "static" means you can call this without creating a QuizData object
  // Just use: QuizData.getQuestions()
  //
  // Returns a list of 4 quiz questions
  static List<QuizQuestion> getQuestions() {
    return [
      // ============================================
      // QUESTION 1: TASTE PREFERENCE
      // ============================================
      // Asks user what flavor they're in the mood for
      QuizQuestion(
        id: 'q1',
        question: 'Quelle saveur te tente ?',
        subtitle: 'Choisis ton mood du moment',
        type: QuestionType.singleChoice,
        options: [
          // OPTION 1: Sweet (Sucré)
          QuizOption(
            id: 'q1_sweet',           // Unique ID for this option
            label: 'Sucré',           // Text shown to user
            icon: '🍰',                // Emoji icon
            tags: ['sweet', 'dessert'], // Tags for matching restaurants
            scores: {                 // Points added to each category if user picks this
              'coffee_shop': 3,       // +3 points to coffee shops
              'patisserie': 3,        // +3 points to patisseries
              'restaurant': 1,        // +1 point to restaurants
            },
          ),
          // OPTION 2: Salty (Salé)
          QuizOption(
            id: 'q1_salty',
            label: 'Salé',
            icon: '🍕',
            tags: ['salty', 'main_dish'],
            scores: {
              'restaurant': 3,        // Salty food = restaurants get most points
              'fast_food': 2,
              'traditional': 2,
            },
          ),
          // OPTION 3: Spicy (Épicé)
          QuizOption(
            id: 'q1_spicy',
            label: 'Épicé',
            icon: '🌶️',
            tags: ['spicy', 'bold'],
            scores: {
              'traditional': 3,       // Spicy = traditional restaurants get most points
              'restaurant': 2,
              'fast_food': 1,
            },
          ),
          // OPTION 4: Fresh & Light (Frais & Léger)
          QuizOption(
            id: 'q1_fresh',
            label: 'Frais & Léger',
            icon: '🥗',
            tags: ['fresh', 'healthy', 'light'],
            scores: {
              'healthy': 3,           // Fresh = healthy places get most points
              'coffee_shop': 2,
              'restaurant': 1,
            },
          ),
        ],
      ),

      // ============================================
      // QUESTION 2: BUDGET
      // ============================================
      // Asks user how much they want to spend
      QuizQuestion(
        id: 'q2',
        question: 'Quel est ton budget ?',
        subtitle: 'Sois honnête, on est entre étudiants 😉',
        type: QuestionType.singleChoice,
        options: [
          // OPTION 1: Low Budget (200-400 DA)
          QuizOption(
            id: 'q2_low',
            label: 'Petit budget\n(200-400 DA)',  // \n = line break
            icon: '💰',
            tags: ['budget', 'cheap', 'student_friendly'],
            scores: {
              'fast_food': 3,         // Cheap = fast food gets most points
              'snack': 3,
              'traditional': 2,
            },
          ),
          // OPTION 2: Medium Budget (400-700 DA)
          QuizOption(
            id: 'q2_medium',
            label: 'Budget moyen\n(400-700 DA)',
            icon: '💵',
            tags: ['moderate', 'balanced'],
            scores: {
              'restaurant': 2,        // Medium budget = balanced scores
              'fast_food': 2,
              'coffee_shop': 2,
            },
          ),
          // OPTION 3: High Budget (700+ DA)
          QuizOption(
            id: 'q2_high',
            label: 'Je me fais plaisir\n(700+ DA)',
            icon: '💳',
            tags: ['premium', 'treat'],
            scores: {
              'restaurant': 3,        // High budget = restaurants get most points
              'coffee_shop': 2,
              'patisserie': 2,
            },
          ),
        ],
      ),

      // ============================================
      // QUESTION 3: MEAL TYPE & SPEED
      // ============================================
      // Asks user what kind of meal they need
      QuizQuestion(
        id: 'q3',
        question: 'C\'est pour quoi ?',
        subtitle: 'Dis-nous ton besoin',
        type: QuestionType.singleChoice,
        options: [
          QuizOption(
            id: 'q3_quick',
            label: 'Vite fait entre 2 cours',
            icon: '⚡',
            tags: ['quick', 'fast', 'snack'],
            scores: {
              'fast_food': 3,
              'snack': 3,
              'coffee_shop': 1,
            },
          ),
          QuizOption(
            id: 'q3_lunch',
            label: 'Un vrai repas',
            icon: '🍽️',
            tags: ['meal', 'lunch', 'dinner'],
            scores: {
              'restaurant': 3,
              'traditional': 2,
              'fast_food': 1,
            },
          ),
          QuizOption(
            id: 'q3_coffee',
            label: 'Pause café/étude',
            icon: '☕',
            tags: ['coffee', 'study', 'chill'],
            scores: {
              'coffee_shop': 3,
              'patisserie': 2,
            },
          ),
          QuizOption(
            id: 'q3_snack',
            label: 'Juste grignoter',
            icon: '🍿',
            tags: ['snack', 'light', 'casual'],
            scores: {
              'snack': 3,
              'fast_food': 2,
              'coffee_shop': 1,
            },
          ),
        ],
      ),

      // ============================================
      // QUESTION 4: AMBIANCE
      // ============================================
      // Asks user about the social context (alone, with friends, studying)
      QuizQuestion(
        id: 'q4',
        question: 'Quelle ambiance ?',
        subtitle: 'Seul, entre potes, ou en mode studieux ?',
        type: QuestionType.singleChoice,
        options: [
          QuizOption(
            id: 'q4_friends',
            label: 'Entre amis',
            icon: '👥',
            tags: ['social', 'friends', 'group'],
            scores: {
              'restaurant': 2,
              'fast_food': 2,
              'coffee_shop': 1,
            },
          ),
          QuizOption(
            id: 'q4_study',
            label: 'Travailler/Étudier',
            icon: '📚',
            tags: ['study', 'quiet', 'wifi'],
            scores: {
              'coffee_shop': 3,
              'restaurant': 1,
            },
          ),
          QuizOption(
            id: 'q4_solo',
            label: 'Solo & rapide',
            icon: '🚶',
            tags: ['solo', 'quick', 'takeaway'],
            scores: {
              'fast_food': 3,
              'snack': 2,
            },
          ),

        ],
      ),
    ];
  }

  // ============================================
  // GET CATEGORY DISPLAY NAMES
  // ============================================
  // Converts category IDs to human-readable names
  // Example: "coffee_shop" → "Coffee Shop"
  //
  // WHY NEEDED?
  // - Category IDs are in English for code consistency
  // - Display names can be in French or any language
  // - Easy to translate the app later
  static Map<String, String> getCategoryNames() {
    return {
      'restaurant': 'Restaurant',              // General restaurants
      'fast_food': 'Fast Food',                // Quick service restaurants
      'coffee_shop': 'Coffee Shop',            // Cafés and coffee places
      'traditional': 'Restaurant Traditionnel', // Traditional Algerian food
      'patisserie': 'Pâtisserie',              // Bakeries and pastry shops
      'snack': 'Snack',                        // Small snack places
      'healthy': 'Healthy',                    // Healthy food options
    };
  }
}
