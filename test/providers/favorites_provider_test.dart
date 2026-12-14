import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:kazescape_2014/models/song.dart';
import 'package:kazescape_2014/providers/favorites_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const song = Song(
    id: 'itunes-123',
    title: 'Matsuri',
    artist: 'Fujii Kaze',
    album: 'LOVE ALL SERVE ALL',
    description: 'A celebration of life.',
    mood: '',
    artworkUrl: 'https://example.com/matsuri.jpg',
  );

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('favorite can be added and removed', () async {
    final provider = FavoritesProvider();

    await provider.toggleFavorite(song);
    expect(provider.isFavorite(song.id), isTrue);
    expect(provider.totalFavorites, 1);

    await provider.toggleFavorite(song);
    expect(provider.isFavorite(song.id), isFalse);
    expect(provider.totalFavorites, 0);
  });

  test('favorite songs persist in local preferences', () async {
    final firstProvider = FavoritesProvider();
    await firstProvider.toggleFavorite(song);

    final secondProvider = FavoritesProvider();
    await secondProvider.ready;

    expect(secondProvider.isFavorite(song.id), isTrue);
    expect(secondProvider.songs.single.title, 'Matsuri');
  });
}
