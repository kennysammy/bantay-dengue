class TriviaItem {
  const TriviaItem({required this.id, required this.question, required this.options, required this.answerIndex, required this.explanation});
  final String id;
  final String question;
  final List<String> options;
  final int answerIndex;
  final String explanation;

  factory TriviaItem.fromMap(String id, Map<String, dynamic> map) => TriviaItem(
        id: id,
        question: map['question'] ?? '',
        options: List<String>.from(map['options'] ?? []),
        answerIndex: map['answerIndex'] ?? 0,
        explanation: map['explanation'] ?? '',
      );

  Map<String, dynamic> toMap() => {
        'question': question,
        'options': options,
        'answerIndex': answerIndex,
        'explanation': explanation,
      };
}
