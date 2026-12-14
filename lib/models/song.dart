class Song {
  final String id;
  final String title;
  final String artist;
  final String album;
  final String description;
  final String mood;
  final String artworkUrl;

  const Song({
    required this.id,
    required this.title,
    this.artist = 'Fujii Kaze',
    required this.album,
    required this.description,
    required this.mood,
    required this.artworkUrl,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'artist': artist,
    'album': album,
    'description': description,
    'mood': mood,
    'artworkUrl': artworkUrl,
  };

  factory Song.fromMap(Map<String, dynamic> map) => Song(
    id: map['id'] as String,
    title: map['title'] as String,
    artist: map['artist'] as String? ?? 'Unknown Artist',
    album: map['album'] as String? ?? 'Unknown Album',
    description: map['description'] as String? ?? '',
    mood: map['mood'] as String? ?? 'Unclassified',
    artworkUrl: map['artworkUrl'] as String? ?? '',
  );
}
