import 'package:flutter/material.dart';

class FavoritesProvider extends ChangeNotifier {
  final Set<String> _favoriteSongIds = {};

  Set<String> get favoriteSongIds => Set.unmodifiable(_favoriteSongIds);

  bool isFavorite(String songId) {
    return _favoriteSongIds.contains(songId);
  }

  void toggleFavorite(String songId) {
    if (_favoriteSongIds.contains(songId)) {
      _favoriteSongIds.remove(songId);
    } else {
      _favoriteSongIds.add(songId);
    }

    notifyListeners();
  }

  int get totalFavorites => _favoriteSongIds.length;
}
