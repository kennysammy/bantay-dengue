class CleanupTask {
  const CleanupTask({
    required this.id,
    required this.userId,
    required this.title,
    required this.completed,
    required this.beforeImage,
    required this.afterImage,
    required this.createdAt,
  });

  final String id;
  final String userId;
  final String title;
  final bool completed;
  final String? beforeImage;
  final String? afterImage;
  final DateTime createdAt;

  factory CleanupTask.fromMap(String id, Map<String, dynamic> map) => CleanupTask(
        id: id,
        userId: map['userId'] ?? '',
        title: map['title'] ?? '',
        completed: map['completed'] ?? false,
        beforeImage: map['beforeImage'],
        afterImage: map['afterImage'],
        createdAt: DateTime.tryParse(map['createdAt'] ?? '') ?? DateTime.now(),
      );

  Map<String, dynamic> toMap() => {
        'userId': userId,
        'title': title,
        'completed': completed,
        'beforeImage': beforeImage,
        'afterImage': afterImage,
        'createdAt': createdAt.toIso8601String(),
      };
}
