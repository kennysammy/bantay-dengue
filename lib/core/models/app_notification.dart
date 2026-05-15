class AppNotification {
  const AppNotification({required this.id, required this.title, required this.body, required this.createdAt, this.isRead = false});
  final String id;
  final String title;
  final String body;
  final DateTime createdAt;
  final bool isRead;

  factory AppNotification.fromMap(String id, Map<String, dynamic> map) => AppNotification(
        id: id,
        title: map['title'] ?? '',
        body: map['body'] ?? '',
        createdAt: DateTime.tryParse(map['createdAt'] ?? '') ?? DateTime.now(),
        isRead: map['isRead'] ?? false,
      );

  Map<String, dynamic> toMap() => {'title': title, 'body': body, 'createdAt': createdAt.toIso8601String(), 'isRead': isRead};
}
