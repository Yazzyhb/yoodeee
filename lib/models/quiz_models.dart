// Quiz Data Models
// These classes define the structure of quiz data
// Easy to replace with API responses later

class QuizQuestion {
  final String id;
  final String question;
  final String? subtitle;
  final List<QuizOption> options;
  final QuestionType type;

  QuizQuestion({
    required this.id,
    required this.question,
    this.subtitle,
    required this.options,
    required this.type,
  });

  // Convert from JSON (for API integration later)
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

class QuizOption {
  final String id;
  final String label;
  final String icon;
  final List<String> tags;
  final Map<String, int> scores;

  QuizOption({
    required this.id,
    required this.label,
    required this.icon,
    required this.tags,
    required this.scores,
  });

  factory QuizOption.fromJson(Map<String, dynamic> json) {
    return QuizOption(
      id: json['id'],
      label: json['label'],
      icon: json['icon'],
      tags: List<String>.from(json['tags']),
      scores: Map<String, int>.from(json['scores']),
    );
  }
}

enum QuestionType {
  singleChoice,
  multipleChoice,
}

class UserPreferences {
  final Map<String, List<String>> answers;
  final Map<String, int> categoryScores;
  final List<String> tags;

  UserPreferences({
    required this.answers,
    required this.categoryScores,
    required this.tags,
  });
}
