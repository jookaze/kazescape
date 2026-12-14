import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/song.dart';
import '../../providers/favorites_provider.dart';
import '../detail/song_detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const List<Song> featuredSongs = [
    Song(
      id: 'song-matsuri-fujii-kaze',
      title: 'Matsuri',
      album: 'LOVE ALL SERVE ALL',
      description: 'A celebration of life, love, and gratitude.',
      mood: 'Uplifting',
      artworkUrl: 'https://is1-ssl.mzstatic.com/image/thumb/Music126/v4/85/2e/2b/852e2b6c-93ec-806a-95b2-8f5eda2f775c/22UMGIM18886.rgb.jpg/600x600bb.jpg',
    ),
    Song(
      id: 'song-shinunoga-e-wa-fujii-kaze',
      title: 'Shinunoga E-Wa',
      album: 'HELP EVER HURT NEVER',
      description: 'An intense expression of devotion.',
      mood: 'Passionate',
      artworkUrl: 'https://is1-ssl.mzstatic.com/image/thumb/Music124/v4/96/4e/5b/964e5b6e-4766-63ba-7e50-9f8a5bd0569e/20UMGIM17280.rgb.jpg/600x600bb.jpg',
    ),
    Song(
      id: 'song-kirari-fujii-kaze',
      title: 'Kirari',
      album: 'LOVE ALL SERVE ALL',
      description: 'A bright and refreshing feeling of freedom.',
      mood: 'Bright',
      artworkUrl: 'https://is1-ssl.mzstatic.com/image/thumb/Music126/v4/85/2e/2b/852e2b6c-93ec-806a-95b2-8f5eda2f775c/22UMGIM18886.rgb.jpg/600x600bb.jpg',
    ),
    Song(
      id: 'song-masshiro-fujii-kaze',
      title: 'Masshiro',
      album: '真っ白 - Single',
      description: 'A song by Fujii Kaze released in February 2025.',
      mood: 'Serene',
      artworkUrl: 'https://is1-ssl.mzstatic.com/image/thumb/Music211/v4/16/4c/17/164c1769-215f-afe3-96cd-7d1e8170e9dd/25UMGIM10778.rgb.jpg/600x600bb.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final favorites = context.watch<FavoritesProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/images/logo/kazescape_icon.png',
              width: 36,
              height: 36,
            ),
            const SizedBox(width: 10),
            const Text('KazeScape'),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(22, 16, 22, 28),
        children: [
          Text('A journal of sound & feeling.', style: textTheme.displayMedium),
          const SizedBox(height: 10),
          Text(
            'Find music that stays with you, keep the songs you love, and leave a note about how they made you feel.',
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Featured tracks', style: textTheme.headlineMedium),
              Text(
                'CURATED',
                style: textTheme.labelSmall?.copyWith(letterSpacing: 1.5),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text('A few places to begin listening.', style: textTheme.bodySmall),
          const SizedBox(height: 16),
          ...featuredSongs.map((song) {
            final isFavorite = favorites.isFavorite(song.id);
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.all(10),
                  leading: Hero(
                    tag: 'song-artwork-${song.id}',
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(9),
                      child: Image.network(
                        song.artworkUrl,
                        width: 58,
                        height: 58,
                        fit: BoxFit.cover,
                        loadingBuilder: (_, child, progress) => progress == null
                            ? child
                            : const SizedBox(
                                width: 58,
                                height: 58,
                                child: Center(
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                              ),
                        errorBuilder: (_, __, ___) => const SizedBox(
                          width: 58,
                          height: 58,
                          child: Icon(Icons.music_note),
                        ),
                      ),
                    ),
                  ),
                  title: Text(song.title),
                  subtitle: Text(
                    '${song.album} • ${song.mood}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: IconButton(
                    tooltip: isFavorite
                        ? 'Remove from favorites'
                        : 'Add to favorites',
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: isFavorite
                          ? Theme.of(context).colorScheme.error
                          : null,
                    ),
                    onPressed: () =>
                        context.read<FavoritesProvider>().toggleFavorite(song),
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SongDetailPage(song: song),
                    ),
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  const Icon(Icons.auto_stories_outlined, size: 30),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Keep a listening journal',
                          style: textTheme.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Choose a song, capture a mood, and write what it means to you.',
                          style: textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
