# 🎯 Quiz Module - Complete Guide

## Overview

The quiz module is designed with **clean separation of concerns** to make backend integration easy. Data is completely separated from UI, making it simple to replace mock data with API calls later.

---

## 📁 File Structure

```
lib/
├── models/
│   └── quiz_models.dart          # Data structures (QuizQuestion, QuizOption, etc.)
├── data/
│   └── quiz_data.dart            # Mock data (replace with API later)
└── pages/
    ├── quiz_page.dart            # Quiz UI and navigation
    └── quiz_result_page.dart     # Results display and scoring logic
```

---

## 🏗️ Architecture

### 1. Models Layer (`quiz_models.dart`)

Defines the data structure. These classes match what your API will return.

**QuizQuestion**:
```dart
class QuizQuestion {
  final String id;              // Unique identifier (e.g., "q1")
  final String question;        // Main question text
  final String? subtitle;       // Optional subtitle/hint
  final List<QuizOption> options; // Answer choices
  final QuestionType type;      // single or multiple choice
}
```

**QuizOption**:
```dart
class QuizOption {
  final String id;              // Unique identifier (e.g., "q1_sweet")
  final String label;           // Display text
  final String icon;            // Emoji or icon identifier
  final List<String> tags;      // Tags for filtering (e.g., ['sweet', 'dessert'])
  final Map<String, int> scores; // Category scores (e.g., {'coffee_shop': 3})
}
```

**UserPreferences**:
```dart
class UserPreferences {
  final Map<String, List<String>> answers;  // User's answers
  final Map<String, int> categoryScores;    // Calculated scores
  final List<String> tags;                  // All selected tags
}
```

---

### 2. Data Layer (`quiz_data.dart`)

Contains mock data. **This is what you'll replace with API calls**.

**Current Structure**:
```dart
class QuizData {
  static List<QuizQuestion> getQuestions() {
    // Returns hardcoded questions
    return [/* questions */];
  }
  
  static Map<String, String> getCategoryNames() {
    // Maps category IDs to display names
    return {
      'restaurant': 'Restaurant',
      'fast_food': 'Fast Food',
      // ...
    };
  }
}
```

**Future API Integration** (example):
```dart
class QuizData {
  static Future<List<QuizQuestion>> getQuestions() async {
    final response = await http.get('https://api.yoodee.com/quiz/questions');
    final data = json.decode(response.body);
    return (data as List)
        .map((json) => QuizQuestion.fromJson(json))
        .toList();
  }
}
```

---

### 3. UI Layer

#### `quiz_page.dart` - Quiz Interface

**State Variables**:
```dart
int currentQuestionIndex = 0;           // Which question we're on
Map<String, String> userAnswers = {};   // Stores user selections
List<QuizQuestion> questions = [];      // All questions
bool isLoading = true;                  // Loading state
```

**Key Methods**:
- `_loadQuestions()`: Loads questions from QuizData
- `_selectOption(optionId)`: Saves user's choice
- `_nextQuestion()`: Moves to next question
- `_previousQuestion()`: Goes back
- `_finishQuiz()`: Navigates to results

**UI Components**:
- Header with back button
- Progress bar (visual + percentage)
- Question text with subtitle
- Option cards (clickable)
- Bottom navigation (Back/Next buttons)

#### `quiz_result_page.dart` - Results & Scoring

**Scoring Logic**:
```dart
void _calculateResults() {
  Map<String, int> scores = {};
  List<String> allTags = [];

  // Loop through each question
  for (var question in widget.questions) {
    final answerId = widget.userAnswers[question.id];
    final selectedOption = question.options.firstWhere(
      (opt) => opt.id == answerId,
    );

    // Collect tags
    allTags.addAll(selectedOption.tags);

    // Add scores to categories
    selectedOption.scores.forEach((category, points) {
      scores[category] = (scores[category] ?? 0) + points;
    });
  }
}
```

**Display Components**:
- Success icon
- Top 3 recommendations (ranked)
- All category scores (with progress bars)
- User preference tags
- Action buttons (View restaurants / Retake quiz)

---

## 🎨 Design System

### Colors
- **Primary**: Orange (`AppColors.primary`)
- **Selected**: Orange with 10% opacity
- **Unselected**: White with gray border
- **Success**: Green
- **Background**: Gray[50]

### Typography
- **Question**: 24px, Bold
- **Subtitle**: 16px, Gray
- **Option**: 16px, Medium/Bold when selected
- **Progress**: 14px

### Spacing
- **Padding**: 20px (standard)
- **Card spacing**: 12px between cards
- **Section spacing**: 24-32px

### Borders
- **Radius**: 16px (cards), 12px (buttons)
- **Selected border**: 2px orange
- **Unselected border**: 1px gray

---

## 📊 Scoring System Explained

### How It Works

Each option has a `scores` map:
```dart
QuizOption(
  id: 'q1_sweet',
  label: 'Sucré',
  scores: {
    'coffee_shop': 3,    // +3 points to coffee shops
    'patisserie': 3,     // +3 points to patisseries
    'restaurant': 1,     // +1 point to restaurants
  },
)
```

### Example Calculation

**User answers**:
1. Q1: Sucré → coffee_shop: +3, patisserie: +3, restaurant: +1
2. Q2: Budget moyen → restaurant: +2, fast_food: +2, coffee_shop: +2
3. Q3: Pause café → coffee_shop: +3, patisserie: +2
4. Q4: Étudier → coffee_shop: +3, restaurant: +1

**Final Scores**:
```
coffee_shop: 3 + 2 + 3 + 3 = 11 points ⭐ (Winner)
patisserie: 3 + 2 = 5 points
restaurant: 1 + 2 + 1 = 4 points
fast_food: 2 points
```

**Result**: Coffee Shop is recommended!

---

## 🔄 Data Flow

```
1. User opens quiz
   ↓
2. QuizPage loads questions from QuizData
   ↓
3. User selects options
   ↓
4. Answers stored in userAnswers map
   ↓
5. User clicks "Terminer"
   ↓
6. Navigate to QuizResultPage
   ↓
7. Calculate scores from answers
   ↓
8. Display ranked recommendations
   ↓
9. User clicks "Voir les restaurants"
   ↓
10. Navigate to home with filters applied
```

---

## 🔌 Backend Integration Guide

### Step 1: Create API Service

Create `lib/services/quiz_service.dart`:
```dart
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/quiz_models.dart';

class QuizService {
  static const String baseUrl = 'https://api.yoodee.com';

  // Fetch questions from API
  static Future<List<QuizQuestion>> getQuestions() async {
    final response = await http.get(Uri.parse('$baseUrl/quiz/questions'));
    
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return (data['questions'] as List)
          .map((json) => QuizQuestion.fromJson(json))
          .toList();
    } else {
      throw Exception('Failed to load questions');
    }
  }

  // Submit quiz results
  static Future<void> submitResults(UserPreferences preferences) async {
    final response = await http.post(
      Uri.parse('$baseUrl/quiz/results'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'answers': preferences.answers,
        'scores': preferences.categoryScores,
        'tags': preferences.tags,
      }),
    );
    
    if (response.statusCode != 200) {
      throw Exception('Failed to submit results');
    }
  }
}
```

### Step 2: Update QuizPage

Replace:
```dart
void _loadQuestions() {
  setState(() {
    questions = QuizData.getQuestions();
    isLoading = false;
  });
}
```

With:
```dart
Future<void> _loadQuestions() async {
  try {
    final loadedQuestions = await QuizService.getQuestions();
    setState(() {
      questions = loadedQuestions;
      isLoading = false;
    });
  } catch (e) {
    setState(() {
      isLoading = false;
      // Show error message
    });
  }
}
```

### Step 3: Submit Results

In `quiz_result_page.dart`, add:
```dart
Future<void> _savePreferences() async {
  try {
    await QuizService.submitResults(preferences);
    // Show success message
  } catch (e) {
    // Show error message
  }
}
```

---

## 🎯 AI Integration (Future)

### Option 1: AI-Enhanced Scoring

Send user answers to AI for smarter recommendations:
```dart
static Future<Map<String, int>> getAIRecommendations(
  Map<String, String> answers,
) async {
  final response = await http.post(
    Uri.parse('$baseUrl/ai/recommend'),
    body: json.encode({'answers': answers}),
  );
  
  return Map<String, int>.from(json.decode(response.body)['scores']);
}
```

### Option 2: Dynamic Question Generation

AI generates personalized follow-up questions:
```dart
static Future<QuizQuestion> getNextQuestion(
  List<String> previousAnswers,
) async {
  final response = await http.post(
    Uri.parse('$baseUrl/ai/next-question'),
    body: json.encode({'previous_answers': previousAnswers}),
  );
  
  return QuizQuestion.fromJson(json.decode(response.body));
}
```

---

## 📝 Adding New Questions

### In Mock Data (Current)

Edit `lib/data/quiz_data.dart`:
```dart
QuizQuestion(
  id: 'q5',  // New question ID
  question: 'Nouvelle question ?',
  subtitle: 'Sous-titre optionnel',
  type: QuestionType.singleChoice,
  options: [
    QuizOption(
      id: 'q5_option1',
      label: 'Option 1',
      icon: '🎯',
      tags: ['tag1', 'tag2'],
      scores: {
        'category1': 3,
        'category2': 1,
      },
    ),
    // More options...
  ],
),
```

### With Backend

Just add the question in your database. The app will automatically fetch and display it.

---

## 🎨 Customization Guide

### Change Colors

Edit `lib/utils/constants.dart`:
```dart
class AppColors {
  static const Color primary = Color(0xFF6200EE);  // New color
}
```

### Change Number of Questions

No code change needed! The app automatically adapts to any number of questions.

### Add New Categories

1. Add category to scoring:
```dart
scores: {
  'new_category': 3,  // New category
}
```

2. Add display name:
```dart
static Map<String, String> getCategoryNames() {
  return {
    'new_category': 'New Category Name',
  };
}
```

### Change Icons

Replace emoji with icon names:
```dart
icon: 'cake',  // Instead of '🍰'
```

Then in UI:
```dart
Icon(Icons.cake)  // Instead of Text(option.icon)
```

---

## 🐛 Common Issues & Solutions

### Issue: Questions not loading
**Solution**: Check `_loadQuestions()` is called in `initState()`

### Issue: Progress bar not updating
**Solution**: Ensure `setState()` is called when changing `currentQuestionIndex`

### Issue: Can't proceed without selecting
**Solution**: This is intentional. Check `canProceed` logic in `_buildBottomButtons()`

### Issue: Scores are wrong
**Solution**: Verify `scores` map in each option. Check calculation logic in `_calculateResults()`

---

## 🚀 Next Steps

1. **Add animations**: Use `AnimatedSwitcher` for question transitions
2. **Add images**: Replace emoji with actual images
3. **Add sound effects**: Play sound on selection
4. **Add skip option**: Allow users to skip questions
5. **Add question explanations**: Show why a recommendation was made
6. **Add social sharing**: Share results on social media
7. **Add history**: Show previous quiz results
8. **Add comparison**: Compare with friends' results

---

## 📊 Testing Checklist

- [ ] All questions display correctly
- [ ] Progress bar updates
- [ ] Can select options
- [ ] Can go back to previous questions
- [ ] Can't proceed without selecting
- [ ] Results calculate correctly
- [ ] Top 3 shows correct order
- [ ] Tags display properly
- [ ] Navigation works (back, home, retake)
- [ ] Works on different screen sizes

---

## 💡 Pro Tips

1. **Keep questions short**: 4-6 questions is ideal
2. **Use clear icons**: Emoji or simple icons work best
3. **Balance scoring**: Don't make one category too dominant
4. **Test with real users**: See if recommendations make sense
5. **Add variety**: Mix question types (taste, budget, mood, etc.)
6. **Make it fun**: Use friendly language and emojis
7. **Show progress**: Users need to know how long it takes
8. **Allow changes**: Let users go back and change answers

---

## 🎓 Learning Resources

- **Flutter Docs**: https://docs.flutter.dev
- **State Management**: https://docs.flutter.dev/data-and-backend/state-mgmt
- **Navigation**: https://docs.flutter.dev/cookbook/navigation
- **HTTP Requests**: https://pub.dev/packages/http

---

**You're all set!** 🎉

The quiz module is ready to use with mock data, and structured for easy backend integration. Just replace `QuizData.getQuestions()` with your API call when ready!
