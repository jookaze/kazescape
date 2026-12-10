import 'package:flutter/material.dart';

import '../../models/song.dart';

class SongDetailPage extends StatelessWidget {
  final Song song;

  const SongDetailPage({super.key, required this.song});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Song Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Song artwork placeholder
            Container(
              width: double.infinity,
              height: 260,
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(Icons.music_note, size: 90, color: colors.primary),
            ),

            const SizedBox(height: 28),

            // Song title
            Text(song.title, style: textTheme.displayMedium),

            const SizedBox(height: 8),

            // Album
            Text(song.album, style: textTheme.bodyMedium),

            const SizedBox(height: 28),

            // Mood section
            Text('Mood', style: textTheme.titleLarge),

            const SizedBox(height: 8),

            Text(song.mood),

            const SizedBox(height: 24),

            // Description section
            Text('About this song', style: textTheme.titleLarge),

            const SizedBox(height: 8),

            Text(song.description, style: textTheme.bodyMedium),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
