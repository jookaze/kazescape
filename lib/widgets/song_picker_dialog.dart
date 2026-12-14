import 'dart:async';

import 'package:flutter/material.dart';

import '../models/itunes_track.dart';
import '../models/song.dart';
import '../services/itunes_service.dart';

class SongPickerDialog extends StatefulWidget {
  final ItunesService? service;

  const SongPickerDialog({super.key, this.service});

  @override
  State<SongPickerDialog> createState() => _SongPickerDialogState();
}

class _SongPickerDialogState extends State<SongPickerDialog> {
  late final ItunesService _service;
  late final bool _ownsService;
  final TextEditingController _controller =
      TextEditingController(text: 'Fujii Kaze');

  static const Duration _debounceDuration = Duration(milliseconds: 500);

  Timer? _debounce;
  List<ItunesTrack> _tracks = [];
  bool _isLoading = true;
  String? _errorMessage;
  String _activeQuery = 'Fujii Kaze';
  int _requestVersion = 0;

  @override
  void initState() {
    super.initState();
    _ownsService = widget.service == null;
    _service = widget.service ?? ItunesService();
    _fetchTracks('Fujii Kaze');
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _requestVersion++;
    _controller.dispose();
    if (_ownsService) _service.dispose();
    super.dispose();
  }

  void _onQueryChanged(String value) {
    _debounce?.cancel();
    final query = value.trim();

    if (query.isEmpty) {
      _requestVersion++;
      setState(() {
        _tracks = [];
        _isLoading = false;
        _errorMessage = null;
        _activeQuery = '';
      });
      return;
    }

    // Invalidate any earlier request immediately so stale results cannot
    // replace the query currently being typed.
    _requestVersion++;
    _debounce = Timer(_debounceDuration, () {
      if (mounted) {
        _fetchTracks(query);
      }
    });
  }

  void _searchNow() {
    _debounce?.cancel();
    final query = _controller.text.trim();

    if (query.isEmpty) {
      setState(() {
        _tracks = [];
        _isLoading = false;
        _errorMessage = null;
        _activeQuery = '';
      });
      return;
    }

    FocusScope.of(context).unfocus();
    _fetchTracks(query);
  }

  Future<void> _fetchTracks(String query) async {
    final requestVersion = ++_requestVersion;

    setState(() {
      _activeQuery = query;
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final tracks = await _service.searchSongs(query);
      if (!mounted || requestVersion != _requestVersion) return;

      setState(() {
        _tracks = tracks;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted || requestVersion != _requestVersion) return;

      setState(() {
        _tracks = [];
        _isLoading = false;
        _errorMessage =
            'Could not load songs. Check your connection and try again.';
      });
    }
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
                onChanged: _onQueryChanged,
                onSubmitted: (_) => _searchNow(),
                decoration: InputDecoration(
                  hintText: 'Search title or artist',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: IconButton(
                    onPressed: _searchNow,
                    tooltip: 'Search songs',
                    icon: const Icon(Icons.arrow_forward),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(child: _buildResults(theme)),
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

  Widget _buildResults(ThemeData theme) {
    if (_isLoading) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 12),
          Text(
            'Searching "$_activeQuery"...',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall,
          ),
        ],
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.cloud_off_outlined, size: 36),
            const SizedBox(height: 8),
            Text(_errorMessage!, textAlign: TextAlign.center),
            TextButton(
              onPressed: _searchNow,
              child: const Text('Try again'),
            ),
          ],
        ),
      );
    }

    if (_activeQuery.isEmpty) {
      return const Center(child: Text('Enter a song title or artist.'));
    }

    if (_tracks.isEmpty) {
      return const Center(
        child: Text('No songs found. Try another search.'),
      );
    }

    return ListView.builder(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      itemCount: _tracks.length,
      itemBuilder: (context, index) {
        final song = _tracks[index].toSong();

        return ListTile(
          contentPadding: EdgeInsets.zero,
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(7),
            child: Image.network(
              song.artworkUrl,
              width: 48,
              height: 48,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) {
                if (progress == null) {
                  return child;
                }
                return const SizedBox(
                  width: 48,
                  height: 48,
                  child: Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return const SizedBox(
                  width: 48,
                  height: 48,
                  child: Icon(Icons.music_note),
                );
              },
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
  }
}
