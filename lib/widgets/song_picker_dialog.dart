import 'package:flutter/material.dart';

import '../models/itunes_track.dart';
import '../models/song.dart';
import '../services/itunes_service.dart';

class SongPickerDialog extends StatefulWidget {
  const SongPickerDialog({super.key});
  @override
  State<SongPickerDialog> createState() => _SongPickerDialogState();
}

class _SongPickerDialogState extends State<SongPickerDialog> {
  final _service = ItunesService();
  final _controller = TextEditingController(text: 'Fujii Kaze');
  late Future<List<ItunesTrack>> _future;

  @override
  void initState() {
    super.initState();
    _future = _service.searchSongs('Fujii Kaze');
  }

  @override
  void dispose() {
    _controller.dispose();
    _service.dispose();
    super.dispose();
  }

  void _search() {
    final term = _controller.text.trim();
    if (term.isEmpty) return;
    setState(() => _future = _service.searchSongs(term));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Dialog(
      insetPadding: const EdgeInsets.all(16),
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.78,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Choose a song', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text(
                'Your journal will be linked to this track.',
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _controller,
                textInputAction: TextInputAction.search,
                onSubmitted: (_) => _search(),
                decoration: InputDecoration(
                  hintText: 'Search title or artist',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: IconButton(
                    onPressed: _search,
                    icon: const Icon(Icons.arrow_forward),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: FutureBuilder<List<ItunesTrack>>(
                  future: _future,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting)
                      return const Center(child: CircularProgressIndicator());
                    if (snapshot.hasError) {
                      return Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              'Could not load songs. Check your connection.',
                            ),
                            TextButton(
                              onPressed: _search,
                              child: const Text('Try again'),
                            ),
                          ],
                        ),
                      );
                    }
                    final tracks = snapshot.data ?? [];
                    if (tracks.isEmpty)
                      return const Center(
                        child: Text('No songs found. Try another search.'),
                      );
                    return ListView.builder(
                      itemCount: tracks.length,
                      itemBuilder: (context, index) {
                        final song = tracks[index].toSong();
                        return ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(7),
                            child: Image.network(
                              song.artworkUrl,
                              width: 48,
                              height: 48,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => const SizedBox(
                                width: 48,
                                height: 48,
                                child: Icon(Icons.music_note),
                              ),
                            ),
                          ),
                          title: Text(
                            song.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Text(
                            song.artist,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          onTap: () => Navigator.pop<Song>(context, song),
                        );
                      },
                    );
                  },
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
