import 'song.dart';

class ItunesTrack {
  final int trackId;
  final String trackName;
  final String artistName;
  final String collectionName;
  final String artworkUrl;
  final String releaseDate;
  final String genre;

  const ItunesTrack({
    required this.trackId,
    required this.trackName,
    required this.artistName,
    required this.collectionName,
    required this.artworkUrl,
    required this.releaseDate,
    required this.genre,
  });

  factory ItunesTrack.fromJson(Map<String, dynamic> json) {
    return ItunesTrack(
      trackId: (json['trackId'] as num?)?.toInt() ?? 0,
      trackName: json['trackName'] as String? ?? 'Unknown Track',
      artistName: json['artistName'] as String? ?? 'Unknown Artist',
      collectionName: json['collectionName'] as String? ?? 'Unknown Album',
      artworkUrl: (json['artworkUrl100'] as String? ?? '')
          .replaceAll('100x100bb', '600x600bb'),
      releaseDate: json['releaseDate'] as String? ?? '',
      genre: json['primaryGenreName'] as String? ?? 'Unknown Genre',
    );
  }

  Song toSong() {
    final titleKey = trackName
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-|-$'), '');
    final artistKey = artistName
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-|-$'), '');
    final songId = titleKey.isEmpty || artistKey.isEmpty
        ? 'itunes-$trackId'
        : 'song-$titleKey-$artistKey';

    return Song(
      id: songId,
    title: trackName,
    artist: artistName,
    album: collectionName,
      description: releaseDate.length >= 4
          ? 'Released ${releaseDate.substring(0, 4)} • $genre'
          : 'A track from the iTunes music catalog • $genre',
      mood: '',
      artworkUrl: artworkUrl,
    );
  }
}
