import 'package:flutter/material.dart';

class LeaderboardPage extends StatelessWidget {
  const LeaderboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final top = List.generate(10, (i) => {'rank': i + 1, 'name': 'User ${i + 1}', 'points': 450 - (i * 20), 'barangay': 'Barangay ${i + 1}'});
    return Scaffold(
      appBar: AppBar(title: const Text('Leaderboard')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Top 10 Users'),
          ...top.map(
            (entry) => Card(
              child: ListTile(
                leading: CircleAvatar(child: Text('${entry['rank']}')),
                title: Text('${entry['name']}'),
                subtitle: Text('${entry['barangay']}'),
                trailing: Text('${entry['points']} pts'),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text('Barangay Rankings and Weekly Champions are Firestore-driven in production mode.'),
        ],
      ),
    );
  }
}
