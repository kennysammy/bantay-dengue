class LeaderboardEntry {
  const LeaderboardEntry({required this.userId, required this.name, required this.barangay, required this.points, required this.rank});
  final String userId;
  final String name;
  final String barangay;
  final int points;
  final int rank;

  factory LeaderboardEntry.fromMap(Map<String, dynamic> map) => LeaderboardEntry(
        userId: map['userId'] ?? '',
        name: map['name'] ?? '',
        barangay: map['barangay'] ?? '',
        points: map['points'] ?? 0,
        rank: map['rank'] ?? 0,
      );

  Map<String, dynamic> toMap() => {'userId': userId, 'name': name, 'barangay': barangay, 'points': points, 'rank': rank};
}
