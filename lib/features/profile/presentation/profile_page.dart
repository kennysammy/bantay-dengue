import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/app_providers.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    final mode = ref.watch(themeModeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const CircleAvatar(radius: 36, child: Icon(Icons.person, size: 32)),
          const SizedBox(height: 8),
          const Center(child: Text('Community Member')),
          const SizedBox(height: 12),
          DropdownButtonFormField<Locale>(
            value: locale,
            decoration: const InputDecoration(labelText: 'Language'),
            items: const [
              DropdownMenuItem(value: Locale('en'), child: Text('English')),
              DropdownMenuItem(value: Locale('fil'), child: Text('Filipino')),
              DropdownMenuItem(value: Locale('hil'), child: Text('Hiligaynon')),
            ],
            onChanged: (value) {
              if (value != null) ref.read(localeProvider.notifier).state = value;
            },
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            value: mode == ThemeMode.dark,
            title: const Text('Dark mode'),
            onChanged: (value) => ref.read(themeModeProvider.notifier).state = value ? ThemeMode.dark : ThemeMode.light,
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () async => ref.read(authServiceProvider).signOut(),
            icon: const Icon(Icons.logout),
            label: const Text('Sign out'),
          ),
        ],
      ),
    );
  }
}
