// ============================================
// IMPORTS
// ============================================
import 'package:flutter/material.dart';                      // Flutter UI components
import 'package:provider/provider.dart';                     // State management
import '../utils/constants.dart';                            // App colors
import '../models/quiz_models.dart';                         // Quiz data structures
import '../data/quiz_data.dart';                             // Quiz questions
import '../providers/user_preferences_provider.dart';        // Global state
import 'quiz_result_page.dart';                              // Next page after quiz

// ============================================
// QUIZ PAGE - MAIN QUIZ SCREEN
// ============================================
// This page displays quiz questions one by one
// User selects answers and navigates through questions
//
// FLOW:
// 1. Load questions from QuizData
// 2. Show question 1 with options
// 3. User selects an option
// 4. User clicks "Suivant" to go to next question
// 5. Repeat until all questions answered
// 6. Calculate results and save to Provider
// 7. Navigate to QuizResultPage

// StatefulWidget = A widget that can change over time (has mutable state)
// We need this because the quiz changes as user answers questions
class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  // Creates the state object that holds the changing data
  @override
  State<QuizPage> createState() => _QuizPageState();
}

// ============================================
// QUIZ PAGE STATE
// ============================================
// This class holds all the CHANGING data for the quiz
class _QuizPageState extends State<QuizPage> {
  
  // ============================================
  // STATE VARIABLES (Data that changes)
  // ============================================
  
  // Which question we're currently showing (starts at 0 = first question)
  int currentQuestionIndex = 0;
  
  // Stores user's answers
  // Key = question ID ("q1", "q2"), Value = selected option ID ("q1_sweet")
  // Example: {"q1": "q1_sweet", "q2": "q2_low"}
  Map<String, String> userAnswers = {};
  
  // List of all quiz questions (loaded from QuizData)
  List<QuizQuestion> questions = [];
  
  // Whether we're still loading questions (shows loading spinner)
  bool isLoading = true;

  // ============================================
  // INIT STATE - RUNS ONCE WHEN PAGE LOADS
  // ============================================
  // This is called automatically when the page is created
  // Think of it as the "setup" function
  @override
  void initState() {
    super.initState();  // Always call this first
    _loadQuestions();   // Load the quiz questions
  }

  // ============================================
  // LOAD QUESTIONS
  // ============================================
  // Gets all quiz questions from QuizData
  // In the future, this could be an API call instead
  void _loadQuestions() {
    // setState() tells Flutter: "I'm changing data, please rebuild the UI"
    setState(() {
      questions = QuizData.getQuestions();  // Get the 4 quiz questions
      isLoading = false;                    // Stop showing loading spinner
    });
  }

  // ============================================
  // SELECT OPTION
  // ============================================
  // Called when user taps on an answer option
  // Saves their selection and updates the UI
  void _selectOption(String optionId) {
    setState(() {
      // Save the answer: questionID -> optionID
      // Example: "q1" -> "q1_sweet"
      userAnswers[questions[currentQuestionIndex].id] = optionId;
    });
  }

  // ============================================
  // NEXT QUESTION
  // ============================================
  // Called when user clicks "Suivant" button
  // Either shows next question OR finishes quiz if it's the last question
  void _nextQuestion() {
    // Check if there are more questions
    // questions.length - 1 because index starts at 0
    // Example: 4 questions means indices 0,1,2,3, so last is 3 (4-1)
    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;  // Move to next question
      });
    } else {
      // No more questions, finish the quiz
      _finishQuiz();
    }
  }

  // ============================================
  // PREVIOUS QUESTION
  // ============================================
  // Called when user clicks "Retour" button
  // Goes back to the previous question
  void _previousQuestion() {
    // Only go back if we're not on the first question
    if (currentQuestionIndex > 0) {
      setState(() {
        currentQuestionIndex--;  // Move to previous question
      });
    }
  }

  // ============================================
  // FINISH QUIZ
  // ============================================
  // Called when user completes all questions
  // Calculates their preferences and navigates to results page
  void _finishQuiz() {
    // ============================================
    // STEP 1: Calculate category scores
    // ============================================
    // This will store total points for each category
    // Example: {"coffee_shop": 10, "restaurant": 5}
    Map<String, int> scores = {};
    
    // This will store all tags from selected options
    // Example: ["sweet", "dessert", "cheap", "quick"]
    List<String> allTags = [];

    // Loop through each question
    for (var question in questions) {
      // Get the option ID that user selected for this question
      final answerId = userAnswers[question.id];
      
      // If user answered this question (not skipped)
      if (answerId != null) {
        // Find the full option object that matches the selected ID
        // firstWhere = find the first item that matches the condition
        final selectedOption = question.options.firstWhere(
          (opt) => opt.id == answerId,
        );

        // Add all tags from this option to our tag list
        // Example: If option has ["sweet", "dessert"], add both
        allTags.addAll(selectedOption.tags);

        // Add the scores from this option to our total scores
        // forEach loops through each category-points pair
        selectedOption.scores.forEach((category, points) {
          // Add points to existing score, or start at 0 if category doesn't exist yet
          // "??" means "if null, use this value instead"
          scores[category] = (scores[category] ?? 0) + points;
        });
      }
    }

    // ============================================
    // STEP 2: Create UserPreferences object
    // ============================================
    final preferences = UserPreferences(
      // Convert answers map to the format UserPreferences expects
      // Map each answer to a list (for future multiple choice support)
      answers: userAnswers.map((key, value) => MapEntry(key, [value])),
      categoryScores: scores,  // Total scores we calculated
      tags: allTags,           // All tags we collected
    );

    // ============================================
    // STEP 3: Save to Provider (global state)
    // ============================================
    // context.read = access the Provider without listening to changes
    // This saves preferences so other pages can access them
    context.read<UserPreferencesProvider>().savePreferences(preferences);

    // ============================================
    // STEP 4: Navigate to results page
    // ============================================
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => QuizResultPage(
          userAnswers: userAnswers,  // Pass answers to results page
          questions: questions,      // Pass questions to results page
        ),
      ),
    );
  }

  // ============================================
  // BUILD METHOD - CREATES THE UI
  // ============================================
  // This method is called every time setState() is called
  // It returns the widgets (UI components) to display
  @override
  Widget build(BuildContext context) {
    // ============================================
    // LOADING STATE
    // ============================================
    // If still loading questions, show a loading spinner
    if (isLoading) {
      return Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    // ============================================
    // PREPARE DATA FOR UI
    // ============================================
    // Get the current question to display
    final question = questions[currentQuestionIndex];
    
    // Calculate progress percentage (0.0 to 1.0)
    // Example: Question 2 of 4 = (2) / 4 = 0.5 = 50%
    final progress = (currentQuestionIndex + 1) / questions.length;
    
    // Get the option ID that user selected for this question (or null if not answered yet)
    final selectedOptionId = userAnswers[question.id];

    // ============================================
    // BUILD THE SCREEN LAYOUT
    // ============================================
    return Scaffold(
      backgroundColor: Colors.grey[50],  // Light grey background
      body: SafeArea(  // Avoids notch/status bar area
        child: Column(  // Stack widgets vertically
          children: [
            _buildHeader(),                    // Orange header with back button
            _buildProgressBar(progress),       // Progress bar showing quiz completion
            Expanded(                          // Takes remaining space
              child: SingleChildScrollView(    // Makes content scrollable
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,  // Align left
                  children: [
                    _buildQuestionCounter(),              // "Question 1" badge
                    const SizedBox(height: 16),           // Spacing
                    _buildQuestionText(question),         // Question text
                    const SizedBox(height: 32),           // Spacing
                    _buildOptions(question, selectedOptionId),  // Answer options
                  ],
                ),
              ),
            ),
            _buildBottomButtons(selectedOptionId),  // "Retour" and "Suivant" buttons
          ],
        ),
      ),
    );
  }

  // ============================================
  // BUILD HEADER
  // ============================================
  // Creates the orange header bar with back button and title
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
            'Quiz Préférences',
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
  // BUILD PROGRESS BAR
  // ============================================
  // Shows how far user is through the quiz (e.g., "Question 2/4 - 50%")
  Widget _buildProgressBar(double progress) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Question ${currentQuestionIndex + 1}/${questions.length}',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                '${(progress * 100).toInt()}%',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================
  // BUILD QUESTION COUNTER
  // ============================================
  // Small orange badge showing "Question 1", "Question 2", etc.
  Widget _buildQuestionCounter() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        'Question ${currentQuestionIndex + 1}',
        style: TextStyle(
          color: AppColors.primary,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // ============================================
  // BUILD QUESTION TEXT
  // ============================================
  // Displays the question and optional subtitle
  Widget _buildQuestionText(QuizQuestion question) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          question.question,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        if (question.subtitle != null) ...[
          const SizedBox(height: 8),
          Text(
            question.subtitle!,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
        ],
      ],
    );
  }

  // ============================================
  // BUILD OPTIONS LIST
  // ============================================
  // Creates a list of all answer options for the current question
  Widget _buildOptions(QuizQuestion question, String? selectedOptionId) {
    return Column(
      children: question.options.map((option) {
        final isSelected = option.id == selectedOptionId;
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _buildOptionCard(option, isSelected),
        );
      }).toList(),
    );
  }

  // ============================================
  // BUILD OPTION CARD
  // ============================================
  // Creates one answer option card with icon, text, and selection state
  Widget _buildOptionCard(QuizOption option, bool isSelected) {
    return GestureDetector(
      onTap: () => _selectOption(option.id),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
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
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary.withOpacity(0.2)
                    : Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  option.icon,
                  style: const TextStyle(fontSize: 28),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                option.label,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: isSelected ? AppColors.primary : Colors.black87,
                ),
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: AppColors.primary,
                size: 24,
              ),
          ],
        ),
      ),
    );
  }

  // ============================================
  // BUILD BOTTOM BUTTONS
  // ============================================
  // Creates the "Retour" and "Suivant" buttons at bottom of screen
  Widget _buildBottomButtons(String? selectedOptionId) {
    // Check if this is the last question (to show "Terminer" instead of "Suivant")
    final isLastQuestion = currentQuestionIndex == questions.length - 1;
    
    // Check if user has selected an option (to enable/disable "Suivant" button)
    final canProceed = selectedOptionId != null;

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
      child: Row(
        children: [
          // Only show "Retour" button if not on first question
          if (currentQuestionIndex > 0)
            Expanded(
              child: OutlinedButton(
                onPressed: _previousQuestion,  // Go back when clicked
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  side: BorderSide(color: AppColors.primary),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Retour',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          // Add spacing between buttons if "Retour" button is visible
          if (currentQuestionIndex > 0) const SizedBox(width: 12),
          Expanded(
            flex: 2,  // Takes 2x more space than "Retour" button
            child: ElevatedButton(
              // Only enable button if user selected an option
              // If canProceed is false, onPressed is null = button disabled
              onPressed: canProceed ? _nextQuestion : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                // Show "Terminer" on last question, "Suivant" on others
                isLastQuestion ? 'Terminer' : 'Suivant',
                style: const TextStyle(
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
