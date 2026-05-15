class Badge {
  const Badge({required this.id, required this.name, required this.description, required this.pointsRequired});
  final String id;
  final String name;
  final String description;
  final int pointsRequired;

  factory Badge.fromMap(String id, Map<String, dynamic> map) => Badge(
        id: id,
        name: map['name'] ?? '',
        description: map['description'] ?? '',
        pointsRequired: map['pointsRequired'] ?? 0,
      );

  Map<String, dynamic> toMap() => {'name': name, 'description': description, 'pointsRequired': pointsRequired};
}
