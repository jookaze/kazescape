import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/favorites_provider.dart';
import '../detail/song_detail_page.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesProvider>();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('My Favorites')),
      body: !favorites.isLoaded
          ? const Center(child: CircularProgressIndicator())
          : favorites.songs.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.favorite_border, size: 48, color: theme.colorScheme.secondary),
                        const SizedBox(height: 16),
                        Text('A collection in the making.', style: theme.textTheme.titleLarge, textAlign: TextAlign.center),
                        const SizedBox(height: 8),
                        Text('Save songs from Discover or a song detail page. They will be waiting here.', textAlign: TextAlign.center, style: theme.textTheme.bodyMedium),
                      ],
                    ),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.all(20),
                  itemCount: favorites.songs.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final song = favorites.songs[index];
                    return Card(
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(10),
                        leading: Hero(
                          tag: 'song-artwork-${song.id}',
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              song.artworkUrl,
                              width: 56,
                              height: 56,
                              fit: BoxFit.cover,
                              loadingBuilder: (context, child, progress) {
                                if (progress == null) return child;
                                return const SizedBox(
                                  width: 56,
                                  height: 56,
                                  child: Center(
                                    child: CircularProgressIndicator(strokeWidth: 2),
                                  ),
                                );
                              },
                              errorBuilder: (_, _, _) => const SizedBox(width: 56, height: 56, child: Icon(Icons.music_note)),
                            ),
                          ),
                        ),
                        title: Text(song.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                        subtitle: Text('${song.artist} • ${song.album}', maxLines: 1, overflow: TextOverflow.ellipsis),
                        trailing: IconButton(
                          tooltip: 'Remove from favorites',
                          icon: const Icon(Icons.favorite),
                          onPressed: () => context.read<FavoritesProvider>().toggleFavorite(song),
                        ),
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SongDetailPage(song: song))),
                      ),
                    );
                  },
                ),
    );
  }
}
