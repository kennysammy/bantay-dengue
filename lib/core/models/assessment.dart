class Assessment {
  const Assessment({
    required this.id,
    required this.userId,
    required this.type,
    required this.riskLabel,
    required this.riskPercent,
    required this.createdAt,
    required this.answers,
  });

  final String id;
  final String userId;
  final String type;
  final String riskLabel;
  final double riskPercent;
  final DateTime createdAt;
  final Map<String, dynamic> answers;

  factory Assessment.fromMap(String id, Map<String, dynamic> map) => Assessment(
        id: id,
        userId: map['userId'] ?? '',
        type: map['type'] ?? 'lifestyle',
        riskLabel: map['riskLabel'] ?? 'LOW',
        riskPercent: (map['riskPercent'] ?? 0).toDouble(),
        createdAt: DateTime.tryParse(map['createdAt'] ?? '') ?? DateTime.now(),
        answers: Map<String, dynamic>.from(map['answers'] ?? {}),
      );

  Map<String, dynamic> toMap() => {
        'userId': userId,
        'type': type,
        'riskLabel': riskLabel,
        'riskPercent': riskPercent,
        'createdAt': createdAt.toIso8601String(),
        'answers': answers,
      };
}
