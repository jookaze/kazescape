import 'package:flutter/material.dart';

import '../../models/song.dart';
import '../detail/song_detail_page.dart';
import '../profile/profile_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const List<Song> songs = [
    Song(
      id: '001',
      title: 'Matsuri',
      album: 'LOVE ALL SERVE ALL',
      description: 'A celebration of life, love, and gratitude.',
      mood: 'Uplifting',
      artworkUrl: '',
    ),
    Song(
      id: '002',
      title: 'Shinunoga E-Wa',
      album: 'HELP EVER HURT NEVER',
      description: 'An intense expression of devotion.',
      mood: 'Passionate',
      artworkUrl: '',
    ),
    Song(
      id: '003',
      title: 'Kirari',
      album: 'LOVE ALL SERVE ALL',
      description: 'A bright and refreshing feeling of freedom.',
      mood: 'Bright',
      artworkUrl: '',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('KazeScape'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            tooltip: 'Profile',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfilePage()),
              );
            },
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text('A journal of sound & feeling.', style: textTheme.headlineLarge),

          const SizedBox(height: 12),

          Text(
            'Explore music, discover moods, '
            'and find something that resonates with you.',
            style: textTheme.bodyMedium,
          ),

          const SizedBox(height: 32),

          Text('Explore the music', style: textTheme.headlineMedium),

          const SizedBox(height: 16),

          ...songs.map((song) {
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: CircleAvatar(
                  backgroundColor: Theme.of(context)
                      .colorScheme
                      .primaryContainer,
                  child: const Icon(Icons.music_note),
                ),
                title: Text(
                  song.title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text('${song.album} • ${song.mood}'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SongDetailPage(song: song),
                    ),
                  );
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}
