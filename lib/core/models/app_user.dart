class AppUser {
  const AppUser({
    required this.id,
    required this.fullName,
    required this.age,
    required this.gender,
    required this.barangay,
    required this.municipality,
    required this.email,
    this.role = 'user',
    this.points = 0,
    this.awarenessLevel = 'Beginner',
  });

  final String id;
  final String fullName;
  final int age;
  final String gender;
  final String barangay;
  final String municipality;
  final String email;
  final String role;
  final int points;
  final String awarenessLevel;

  factory AppUser.fromMap(String id, Map<String, dynamic> map) => AppUser(
        id: id,
        fullName: map['fullName'] ?? '',
        age: map['age'] ?? 0,
        gender: map['gender'] ?? '',
        barangay: map['barangay'] ?? '',
        municipality: map['municipality'] ?? '',
        email: map['email'] ?? '',
        role: map['role'] ?? 'user',
        points: map['points'] ?? 0,
        awarenessLevel: map['awarenessLevel'] ?? 'Beginner',
      );

  Map<String, dynamic> toMap() => {
        'fullName': fullName,
        'age': age,
        'gender': gender,
        'barangay': barangay,
        'municipality': municipality,
        'email': email,
        'role': role,
        'points': points,
        'awarenessLevel': awarenessLevel,
      };
}
