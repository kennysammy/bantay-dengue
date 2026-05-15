import 'package:flutter/material.dart';

class AwarenessPage extends StatelessWidget {
  const AwarenessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dengue Awareness Campaign')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(child: ListTile(title: Text('Fact'), subtitle: Text('Dengue mosquitoes can breed in clean stagnant water.'))),
          const Card(child: ListTile(title: Text('Myth vs Fact'), subtitle: Text('Myth: Mosquitoes only breed in dirty water.\nFact: They can breed in clean water too.'))),
          const Card(child: ListTile(title: Text('Daily Tip'), subtitle: Text('Inspect and empty water-holding containers daily.'))),
          const Divider(),
          const Text('Trivia'),
          ...const [
            'True or False: “Mosquitoes only breed in dirty water.”',
            'How long does it take mosquito eggs to hatch?',
            'What time do dengue mosquitoes usually bite?',
          ].map((q) => ListTile(title: Text(q), trailing: const Icon(Icons.quiz))),
          const Divider(),
          const Text('Educational content (Firestore-driven): videos, infographics, barangay announcements.'),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.share),
            label: const Text('Share awareness poster'),
          ),
        ],
      ),
    );
  }
}
