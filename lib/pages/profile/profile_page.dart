import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../services/auth_service.dart';
import 'settings_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text('Your Profile')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          CircleAvatar(
            radius: 38,
            backgroundColor: theme.colorScheme.primaryContainer,
            child: Icon(Icons.person_outline, size: 40, color: theme.colorScheme.onSurface),
          ),
          const SizedBox(height: 18),
          Text(user?.displayName?.isNotEmpty == true ? user!.displayName! : 'Music enthusiast', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 6),
          Text(user?.email ?? 'Your personal space in KazeScape.', style: theme.textTheme.bodyMedium),
          const SizedBox(height: 28),
          Card(
            child: ListTile(
              leading: const Icon(Icons.tune),
              title: const Text('Settings'),
              subtitle: const Text('Appearance and app preferences'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsPage())),
            ),
          ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: () async {
              try {
                await AuthService().signOut();
              } catch (_) {
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Could not sign out. Please try again.')),
                );
              }
            },
            icon: const Icon(Icons.logout),
            label: const Text('Sign out'),
          ),
        ],
      ),
    );
  }
}
