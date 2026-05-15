class SymptomEntry {
  const SymptomEntry({
    required this.id,
    required this.userId,
    required this.symptoms,
    required this.severeSymptoms,
    required this.temperature,
    required this.severity,
    required this.code,
    required this.createdAt,
    this.photoUrls = const [],
    this.thermometerImageUrl,
  });

  final String id;
  final String userId;
  final List<String> symptoms;
  final List<String> severeSymptoms;
  final double temperature;
  final double severity;
  final String code;
  final DateTime createdAt;
  final List<String> photoUrls;
  final String? thermometerImageUrl;

  factory SymptomEntry.fromMap(String id, Map<String, dynamic> map) => SymptomEntry(
        id: id,
        userId: map['userId'] ?? '',
        symptoms: List<String>.from(map['symptoms'] ?? []),
        severeSymptoms: List<String>.from(map['severeSymptoms'] ?? []),
        temperature: (map['temperature'] ?? 0).toDouble(),
        severity: (map['severity'] ?? 0).toDouble(),
        code: map['code'] ?? 'GREEN',
        createdAt: DateTime.tryParse(map['createdAt'] ?? '') ?? DateTime.now(),
        photoUrls: List<String>.from(map['photoUrls'] ?? []),
        thermometerImageUrl: map['thermometerImageUrl'],
      );

  Map<String, dynamic> toMap() => {
        'userId': userId,
        'symptoms': symptoms,
        'severeSymptoms': severeSymptoms,
        'temperature': temperature,
        'severity': severity,
        'code': code,
        'createdAt': createdAt.toIso8601String(),
        'photoUrls': photoUrls,
        'thermometerImageUrl': thermometerImageUrl,
      };
}
