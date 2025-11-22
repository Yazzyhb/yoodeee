// ============================================
// QUIZ DATA MODELS
// ============================================
// These classes define the STRUCTURE (blueprint) of our quiz data
// Think of them as templates that describe what a quiz question looks like
//
// WHY SEPARATE FILES FOR MODELS?
// - Keeps code organized
// - Easy to understand what data we're working with
// - Easy to replace with real API data later (backend integration)
//
// ANALOGY: Like a form template - it defines what fields exist,
// but doesn't contain the actual data yet

// ============================================
// QUIZ QUESTION CLASS
// ============================================
// Represents ONE quiz question with all its properties
class QuizQuestion {
  // Unique identifier for this question (example: "q1", "q2")
  final String id;
  
  // The main question text (example: "Quelle saveur te tente ?")
  final String question;
  
  // Optional subtitle for extra context ("?" means it can be null/empty)
  final String? subtitle;
  
  // List of answer options for this question
  // Each option is a QuizOption object (defined below)
  final List<QuizOption> options;
  
  // Type of question (single choice or multiple choice)
  // Uses the QuestionType enum (defined at bottom of file)
  final QuestionType type;

  // CONSTRUCTOR: This is how we CREATE a QuizQuestion object
  // "required" means you MUST provide these values when creating a question
  // "this.subtitle" is optional (no "required" keyword)
  QuizQuestion({
    required this.id,
    required this.question,
    this.subtitle,
    required this.options,
    required this.type,
  });

  // ============================================
  // FROM JSON METHOD
  // ============================================
  // Converts JSON data (from API) into a QuizQuestion object
  // "factory" means this creates and returns a new QuizQuestion
  //
  // WHEN WILL WE USE THIS?
  // When you connect to a backend API, it sends data as JSON (text format)
  // This method converts that JSON into a proper Dart object we can use
  //
  // EXAMPLE JSON:
  // {
  //   "id": "q1",
  //   "question": "Quelle saveur te tente ?",
  //   "subtitle": "Choisis ton mood",
  //   "type": "singleChoice",
  //   "options": [...]
  // }
  factory QuizQuestion.fromJson(Map<String, dynamic> json) {
    return QuizQuestion(
      id: json['id'],
      question: json['question'],
      subtitle: json['subtitle'],
      options: (json['options'] as List)
          .map((opt) => QuizOption.fromJson(opt))
          .toList(),
      type: QuestionType.values.firstWhere(
        (e) => e.toString() == 'QuestionType.${json['type']}',
      ),
    );
  }
}

// ============================================
// QUIZ OPTION CLASS
// ============================================
// Represents ONE answer option in a quiz question
// Example: "Sucré" with icon 🍰
class QuizOption {
  // Unique identifier for this option (example: "q1_sweet")
  final String id;
  
  // Text displayed to user (example: "Sucré")
  final String label;
  
  // Emoji icon displayed with the option (example: "🍰")
  final String icon;
  
  // List of preference tags associated with this option
  // Example: ["sweet", "dessert"]
  final List<String> tags;
  
  // Category scores for this option
  // Example: {"coffee_shop": 3, "patisserie": 3}
  // Means: If user picks this, add 3 points to coffee_shop and 3 to patisserie
  final Map<String, int> scores;

  // CONSTRUCTOR: How we create a QuizOption object
  QuizOption({
    required this.id,
    required this.label,
    required this.icon,
    required this.tags,
    required this.scores,
  });

  // Convert JSON data into a QuizOption object (for API integration)
  factory QuizOption.fromJson(Map<String, dynamic> json) {
    return QuizOption(
      id: json['id'],
      label: json['label'],
      icon: json['icon'],
      // Convert JSON array to Dart List<String>
      tags: List<String>.from(json['tags']),
      // Convert JSON object to Dart Map<String, int>
      scores: Map<String, int>.from(json['scores']),
    );
  }
}

// ============================================
// QUESTION TYPE ENUM
// ============================================
// An "enum" is a list of predefined constant values
// Like a dropdown with only specific allowed options
//
// WHY USE ENUM?
// - Prevents typos (can't accidentally write "singleChoic" instead of "singleChoice")
// - Makes code more readable
// - IDE can auto-suggest the options
enum QuestionType {
  singleChoice,    // User can pick only ONE answer
  multipleChoice,  // User can pick MULTIPLE answers (not used yet, but ready for future)
}

// ============================================
// USER PREFERENCES CLASS
// ============================================
// Stores the RESULTS of a completed quiz
// This is what gets saved in the Provider after user finishes quiz
class UserPreferences {
  // User's answers to each question
  // Example: {"q1": ["q1_sweet"], "q2": ["q2_low"]}
  // Key = question ID, Value = list of selected option IDs
  final Map<String, List<String>> answers;
  
  // Total scores for each restaurant category
  // Example: {"coffee_shop": 10, "restaurant": 5, "fast_food": 3}
  // Higher score = better match for that category
  final Map<String, int> categoryScores;
  
  // All tags collected from user's selected options
  // Example: ["sweet", "dessert", "cheap", "student_friendly", "quick"]
  // Used to match with restaurant tags
  final List<String> tags;

  // CONSTRUCTOR: How we create a UserPreferences object
  UserPreferences({
    required this.answers,
    required this.categoryScores,
    required this.tags,
  });
}
