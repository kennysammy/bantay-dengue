import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/app_providers.dart';

class AdminDashboardPage extends ConsumerWidget {
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final firebaseUser = ref.watch(authServiceProvider).currentUser;
    if (firebaseUser == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Admin Dashboard')),
        body: const Center(child: Text('Admin access only. Sign in with an authorized admin account.')),
      );
    }

    return FutureBuilder<bool>(
      future: _isAdmin(ref, firebaseUser.uid),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        if (snapshot.data == false) {
          return Scaffold(
            appBar: AppBar(title: const Text('Admin Dashboard')),
            body: const Center(child: Text('Access denied. Admin role required.')),
          );
        }
        return Scaffold(
          appBar: AppBar(title: const Text('Admin Dashboard')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: const [
              _AdminTile(title: 'View Reports', subtitle: 'Monitor risk and symptom submissions.'),
              _AdminTile(title: 'Monitor Users', subtitle: 'Review community engagement and safety scores.'),
              _AdminTile(title: 'Send Announcements', subtitle: 'Broadcast barangay and municipality alerts.'),
              _AdminTile(title: 'Manage Trivia Content', subtitle: 'Create and update awareness quiz items.'),
              _AdminTile(title: 'Manage Alerts', subtitle: 'Update active dengue warning banners.'),
              _AdminTile(title: 'Basic Analytics', subtitle: 'Track user count, submissions, active streaks.'),
              Text('Role gate: Firebase custom claims (admin=true) or users/{uid}.role == "admin".'),
            ],
          ),
        );
      },
    );
  }

  Future<bool> _isAdmin(WidgetRef ref, String uid) async {
    final token = await ref.read(firebaseAuthProvider).currentUser?.getIdTokenResult(true);
    if (token?.claims?['admin'] == true) return true;
    final userDoc = await ref.read(firestoreProvider).collection('users').doc(uid).get();
    return userDoc.data()?['role'] == 'admin';
  }
}

class _AdminTile extends StatelessWidget {
  const _AdminTile({required this.title, required this.subtitle});
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.admin_panel_settings),
        title: Text(title),
        subtitle: Text(subtitle),
      ),
    );
  }
}
