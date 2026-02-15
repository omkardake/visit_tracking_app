class Questionnaire {
  final int id;
  final String title;
  final String description;
  final List<Question> questions;

  Questionnaire({
    required this.id,
    required this.title,
    required this.description,
    required this.questions,
  });

  factory Questionnaire.fromJson(Map<String, dynamic> json) {
    return Questionnaire(
      id: int.tryParse(json['id'].toString()) ?? 0, 
      title: json['questionnaire_name'] ?? 'Untitled',
      description: json['short_description'] ?? '',
      questions: (json['questions'] as List?)
              ?.map((q) => Question.fromJson(q))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'questionnaire_name': title,
        'short_description': description,
        'questions': questions.map((q) => q.toJson()).toList(),
      };
}

class Question {
  final int id;
  final String questionText;
  final List<String> options;

  Question({
    required this.id,
    required this.questionText,
    required this.options,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: int.tryParse(json['question_id'].toString()) ?? 0,
      questionText: json['question'] ?? '',
      options: List<String>.from(json['options'] ?? []),
    );
  }

  Map<String, dynamic> toJson() => {
        'question_id': id,
        'question': questionText,
        'options': options,
      };
}
