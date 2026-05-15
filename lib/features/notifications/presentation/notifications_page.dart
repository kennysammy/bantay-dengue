import 'package:flutter/material.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = const [
      'Daily reminder: Remove stagnant water around your home.',
      'Barangay alert: Increased dengue cases reported this week.',
      'Weekly tip: Use window screens and mosquito repellant.',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (_, index) => ListTile(
          leading: const Icon(Icons.notifications_active),
          title: Text(items[index]),
        ),
      ),
    );
  }
}
