import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/song.dart';

class FavoritesProvider extends ChangeNotifier {
  static const _storageKey = 'favorite_songs_v1';
  final Map<String, Song> _songs = {};
  late final Future<void> _loadFuture;
  bool _isLoaded = false;

  FavoritesProvider() {
    _loadFuture = _loadFavorites();
  }

  List<Song> get songs => List.unmodifiable(_songs.values);
  Set<String> get favoriteSongIds => Set.unmodifiable(_songs.keys);
  bool get isLoaded => _isLoaded;
  Future<void> get ready => _loadFuture;
  int get totalFavorites => _songs.length;

  bool isFavorite(String songId) => _songs.containsKey(songId);

  Future<void> _loadFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_storageKey);
      if (raw != null) {
        final decoded = jsonDecode(raw) as List<dynamic>;
        for (final item in decoded) {
          final song = Song.fromMap(Map<String, dynamic>.from(item as Map));
          _songs[song.id] = song;
        }
      }
    } catch (_) {
      // A malformed local cache should not prevent music discovery.
      _songs.clear();
    } finally {
      _isLoaded = true;
      notifyListeners();
    }
  }

  Future<void> toggleFavorite(Song song) async {
    await _loadFuture;
    if (_songs.containsKey(song.id)) {
      _songs.remove(song.id);
    } else {
      _songs[song.id] = song;
    }
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _storageKey,
      jsonEncode(_songs.values.map((item) => item.toMap()).toList()),
    );
  }
}
