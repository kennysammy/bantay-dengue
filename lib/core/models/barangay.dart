class Barangay {
  const Barangay({required this.id, required this.name, required this.municipality, required this.riskLevel});
  final String id;
  final String name;
  final String municipality;
  final String riskLevel;

  factory Barangay.fromMap(String id, Map<String, dynamic> map) => Barangay(
        id: id,
        name: map['name'] ?? '',
        municipality: map['municipality'] ?? '',
        riskLevel: map['riskLevel'] ?? 'LOW',
      );

  Map<String, dynamic> toMap() => {'name': name, 'municipality': municipality, 'riskLevel': riskLevel};
}
