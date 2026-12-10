import 'package:flutter/material.dart';

import '../auth/login_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Your Profile')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CircleAvatar(radius: 38, child: Icon(Icons.person, size: 40)),

            const SizedBox(height: 20),

            Text('Music enthusiast', style: textTheme.headlineMedium),

            const SizedBox(height: 8),

            Text(
              'Your personal space in KazeScape.',
              style: textTheme.bodyMedium,
            ),

            const SizedBox(height: 32),

            const ListTile(
              leading: Icon(Icons.favorite_border),
              title: Text('My Favorites'),
              contentPadding: EdgeInsets.zero,
            ),

            const ListTile(
              leading: Icon(Icons.book_outlined),
              title: Text('My Wind Journal'),
              contentPadding: EdgeInsets.zero,
            ),

            const ListTile(
              leading: Icon(Icons.settings_outlined),
              title: Text('Settings'),
              contentPadding: EdgeInsets.zero,
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginPage()),
                    (route) => false,
                  );
                },
                icon: const Icon(Icons.logout),
                label: const Text('Sign out'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
