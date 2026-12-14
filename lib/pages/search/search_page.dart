import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/itunes_track.dart';
import '../../providers/favorites_provider.dart';
import '../../services/itunes_service.dart';
import '../detail/song_detail_page.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final ItunesService _itunesService = ItunesService();
  final TextEditingController _searchController = TextEditingController();
  late Future<List<ItunesTrack>> _searchFuture;

  @override
  void initState() {
    super.initState();
    _searchController.text = 'Fujii Kaze';
    _searchFuture = _itunesService.searchSongs('Fujii Kaze');
  }

  void _searchSongs() {
    final keyword = _searchController.text.trim();
    if (keyword.isEmpty) return;
    FocusScope.of(context).unfocus();
    setState(() => _searchFuture = _itunesService.searchSongs(keyword));
  }

  @override
  void dispose() {
    _searchController.dispose();
    _itunesService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Discover Music')),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Find your next favorite song.',
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Search the iTunes catalog and save the tracks that stay with you.',
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _searchController,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (_) => _searchSongs(),
                    decoration: InputDecoration(
                      hintText: 'Search songs or artists...',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: IconButton(
                        onPressed: _searchSongs,
                        icon: const Icon(Icons.arrow_forward),
                        tooltip: 'Search',
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text('Search results', style: theme.textTheme.titleMedium),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: FutureBuilder<List<ItunesTrack>>(
                future: _searchFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return _messageState(
                      context,
                      icon: Icons.cloud_off_outlined,
                      title: 'Music is out of reach',
                      message: 'Check your connection, then try loading the catalog again.',
                      action: 'Try again',
                      onAction: _searchSongs,
                    );
                  }
                  final tracks = snapshot.data ?? [];
                  if (tracks.isEmpty) {
                    return _messageState(
                      context,
                      icon: Icons.music_off_outlined,
                      title: 'No songs found',
                      message: 'Try another title or artist.',
                    );
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                    itemCount: tracks.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) =>
                        _trackTile(context, tracks[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _trackTile(BuildContext context, ItunesTrack track) {
    final song = track.toSong();
    final favorites = context.watch<FavoritesProvider>();
    final isFavorite = favorites.isFavorite(song.id);

    return Card(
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
                        child: CircularProgressIndicator(strokeWidth: 2),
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
        title: Text(song.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(
          '${song.artist} • ${song.album}',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: IconButton(
          tooltip: isFavorite ? 'Remove from favorites' : 'Add to favorites',
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: isFavorite ? Theme.of(context).colorScheme.error : null,
          ),
          onPressed: () =>
              context.read<FavoritesProvider>().toggleFavorite(song),
        ),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => SongDetailPage(song: song)),
        ),
      ),
    );
  }

  Widget _messageState(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String message,
    String? action,
    VoidCallback? onAction,
  }) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 46, color: theme.colorScheme.secondary),
            const SizedBox(height: 14),
            Text(
              title,
              style: theme.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            if (action != null && onAction != null) ...[
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: onAction,
                icon: const Icon(Icons.refresh),
                label: Text(action),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
