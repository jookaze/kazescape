import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/song.dart';
import '../../providers/favorites_provider.dart';
import '../detail/song_detail_page.dart';
import '../profile/profile_page.dart';
import '../search/search_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const List<Song> songs = [
    Song(
      id: '001',
      title: 'Matsuri',
      album: 'LOVE ALL SERVE ALL',
      description: 'A celebration of life, love, and gratitude.',
      mood: 'Uplifting',
      artworkUrl: 'https://is1-ssl.mzstatic.com/image/thumb/Music126/v4/85/2e/2b/852e2b6c-93ec-806a-95b2-8f5eda2f775c/22UMGIM18886.rgb.jpg/100x100bb.jpg',
    ),
    Song(
      id: '002',
      title: 'Shinunoga E-Wa',
      album: 'HELP EVER HURT NEVER',
      description: 'An intense expression of devotion.',
      mood: 'Passionate',
      artworkUrl: 'https://is1-ssl.mzstatic.com/image/thumb/Music124/v4/96/4e/5b/964e5b6e-4766-63ba-7e50-9f8a5bd0569e/20UMGIM17280.rgb.jpg/100x100bb.jpg',
    ),
    Song(
      id: '003',
      title: 'Kirari',
      album: 'LOVE ALL SERVE ALL',
      description: 'A bright and refreshing feeling of freedom.',
      mood: 'Bright',
      artworkUrl: 'https://is1-ssl.mzstatic.com/image/thumb/Music126/v4/85/2e/2b/852e2b6c-93ec-806a-95b2-8f5eda2f775c/22UMGIM18886.rgb.jpg/100x100bb.jpg',
    ),
    Song(
      id: 'masshiro',
      title: 'Masshiro',
      album: '真っ白 - Single',
      description: 'A song by Fujii Kaze released in February 2025.',
      mood: 'Serene',
      artworkUrl: 'https://is1-ssl.mzstatic.com/image/thumb/Music211/v4/16/4c/17/164c1769-215f-afe3-96cd-7d1e8170e9dd/25UMGIM10778.rgb.jpg/100x100bb.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    // W3: Memantau perubahan state Favorites.
    final favorites = context.watch<FavoritesProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/images/logo/kazescape_icon.png',
              width: 38,
              height: 38,
              fit: BoxFit.cover,
            ),
            const SizedBox(width: 10),
            const Text('KazeScape'),
          ],
        ),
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
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Search Music',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SearchPage()),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: songs.length + 2,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'A journal of sound & feeling.',
                  style: textTheme.headlineLarge,
                ),
                const SizedBox(height: 12),
                Text(
                  'Explore music, discover moods, '
                  'and find something that resonates with you.',
                  style: textTheme.bodyMedium,
                ),
                const SizedBox(height: 32),
                Text('Explore the music', style: textTheme.headlineMedium),
                const SizedBox(height: 16),
              ],
            );
          }

          if (index == 1) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Your collection', style: textTheme.titleMedium),
                  Text(
                    '${favorites.totalFavorites} favorites',
                    style: textTheme.bodySmall,
                  ),
                ],
              ),
            );
          }

          final song = songs[index - 2];
          final isFavorite = favorites.isFavorite(song.id);

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(10),

              leading: Hero(
                tag: 'song-artwork-${song.id}',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: SizedBox(
                    width: 56,
                    height: 56,
                    child: Image.network(
                      song.artworkUrl,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;

                        return const Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return _buildArtworkFallback(context);
                      },
                    ),
                  ),
                ),
              ),

              title: Text(song.title),
              subtitle: Text('${song.album} • ${song.mood}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    tooltip: isFavorite
                        ? 'Remove from favorites'
                        : 'Add to favorites',
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: isFavorite ? Colors.redAccent : null,
                    ),
                    // W3: Mengubah state melalui context.read.
                    onPressed: () {
                      context.read<FavoritesProvider>().toggleFavorite(song.id);
                    },
                  ),
                  const Icon(Icons.arrow_forward_ios, size: 16),
                ],
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => SongDetailPage(song: song)),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildArtworkFallback(BuildContext context) {
    return ColoredBox(
      color: Theme.of(context).colorScheme.primaryContainer,
      child: const Center(child: Icon(Icons.music_note)),
    );
  }
}
