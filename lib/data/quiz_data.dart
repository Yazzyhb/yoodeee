import '../models/quiz_models.dart';

// Mock Quiz Data
// This file contains all quiz questions and options
// Easy to replace with API calls later

class QuizData {

  static List<QuizQuestion> getQuestions() {
    return [
      // Question 1: Taste Preference
      QuizQuestion(
        id: 'q1',
        question: 'Quelle saveur te tente ?',
        subtitle: 'Choisis ton mood du moment',
        type: QuestionType.singleChoice,
        options: [
          QuizOption(
            id: 'q1_sweet',
            label: 'Sucré',
            icon: '🍰',
            tags: ['sweet', 'dessert'],
            scores: {
              'coffee_shop': 3,
              'patisserie': 3,
              'restaurant': 1,
            },
          ),
          QuizOption(
            id: 'q1_salty',
            label: 'Salé',
            icon: '🍕',
            tags: ['salty', 'main_dish'],
            scores: {
              'restaurant': 3,
              'fast_food': 2,
              'traditional': 2,
            },
          ),
          QuizOption(
            id: 'q1_spicy',
            label: 'Épicé',
            icon: '🌶️',
            tags: ['spicy', 'bold'],
            scores: {
              'traditional': 3,
              'restaurant': 2,
              'fast_food': 1,
            },
          ),
          QuizOption(
            id: 'q1_fresh',
            label: 'Frais & Léger',
            icon: '🥗',
            tags: ['fresh', 'healthy', 'light'],
            scores: {
              'healthy': 3,
              'coffee_shop': 2,
              'restaurant': 1,
            },
          ),
        ],
      ),

      // Question 2: Budget
      QuizQuestion(
        id: 'q2',
        question: 'Quel est ton budget ?',
        subtitle: 'Sois honnête, on est entre étudiants 😉',
        type: QuestionType.singleChoice,
        options: [
          QuizOption(
            id: 'q2_low',
            label: 'Petit budget\n(200-400 DA)',
            icon: '💰',
            tags: ['budget', 'cheap', 'student_friendly'],
            scores: {
              'fast_food': 3,
              'snack': 3,
              'traditional': 2,
            },
          ),
          QuizOption(
            id: 'q2_medium',
            label: 'Budget moyen\n(400-700 DA)',
            icon: '💵',
            tags: ['moderate', 'balanced'],
            scores: {
              'restaurant': 2,
              'fast_food': 2,
              'coffee_shop': 2,
            },
          ),
          QuizOption(
            id: 'q2_high',
            label: 'Je me fais plaisir\n(700+ DA)',
            icon: '💳',
            tags: ['premium', 'treat'],
            scores: {
              'restaurant': 3,
              'coffee_shop': 2,
              'patisserie': 2,
            },
          ),
        ],
      ),

      // Question 3: Meal Type & Speed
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

      // Question 4: Ambiance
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

  // Category names for scoring
  static Map<String, String> getCategoryNames() {
    return {
      'restaurant': 'Restaurant',
      'fast_food': 'Fast Food',
      'coffee_shop': 'Coffee Shop',
      'traditional': 'Restaurant Traditionnel',
      'patisserie': 'Pâtisserie',
      'snack': 'Snack',
      'healthy': 'Healthy',
    };
  }
}
