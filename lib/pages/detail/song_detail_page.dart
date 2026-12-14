import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/song.dart';
import '../../providers/favorites_provider.dart';

class SongDetailPage extends StatefulWidget {
  final Song song;

  const SongDetailPage({super.key, required this.song});

  @override
  State<SongDetailPage> createState() => _SongDetailPageState();
}

class _SongDetailPageState extends State<SongDetailPage> {
  @override
  Widget build(BuildContext context) {
    final song = widget.song;
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    // W3: Memantau status favorit lagu.
    final favorites = context.watch<FavoritesProvider>();
    final isFavorite = favorites.isFavorite(song.id);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Song Details'),
        actions: [
          // W6: Animasi perubahan ukuran tombol favorit.
          AnimatedScale(
            scale: isFavorite ? 1.15 : 1.0,
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            child: IconButton(
              tooltip: isFavorite
                  ? 'Remove from favorites'
                  : 'Add to favorites',
              icon: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                transitionBuilder: (child, animation) {
                  return ScaleTransition(scale: animation, child: child);
                },
                child: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  key: ValueKey(isFavorite),
                  color: isFavorite ? Colors.redAccent : null,
                ),
              ),
              // W3: Mengubah state melalui context.read.
              onPressed: () {
                context.read<FavoritesProvider>().toggleFavorite(song);
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // W6: Hero transition pada artwork lagu.
            Hero(
              tag: 'song-artwork-${song.id}',
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Image.network(
                    song.artworkUrl,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;

                      return const Center(child: CircularProgressIndicator());
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return ColoredBox(
                        color: colors.primaryContainer,
                        child: Icon(
                          Icons.music_note,
                          size: 90,
                          color: colors.primary,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),

            const SizedBox(height: 28),

            Text(song.title, style: textTheme.displayMedium),

            const SizedBox(height: 8),

            Text(song.artist, style: textTheme.titleMedium),

            const SizedBox(height: 4),

            Text(song.album, style: textTheme.bodyMedium),

            const SizedBox(height: 20),

            Row(
              children: [
                Icon(Icons.favorite, size: 18, color: colors.primary),
                const SizedBox(width: 8),
                Text(
                  '${favorites.totalFavorites} songs in your favorites',
                  style: textTheme.bodySmall,
                ),
              ],
            ),

            const SizedBox(height: 28),

            if (song.mood.isNotEmpty) ...[
              Text('Mood', style: textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(song.mood),
              const SizedBox(height: 24),
            ],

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
