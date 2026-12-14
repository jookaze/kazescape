class JournalEntry {
  final int? id;
  final String title;
  final String songId;
  final String songName;
  final String artistName;
  final String artworkUrl;
  final String mood;
  final String note;
  final String createdAt;

  const JournalEntry({
    this.id,
    required this.title,
    required this.songName,
    this.songId = '',
    this.artistName = '',
    this.artworkUrl = '',
    required this.mood,
    required this.note,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'song_id': songId,
    'song_name': songName,
    'artist_name': artistName,
    'artwork_url': artworkUrl,
    'mood': mood,
    'note': note,
    'created_at': createdAt,
  };

  factory JournalEntry.fromMap(Map<String, dynamic> map) => JournalEntry(
    id: map['id'] as int?,
    title: map['title'] as String,
    songId: map['song_id'] as String? ?? '',
    songName: map['song_name'] as String,
    artistName: map['artist_name'] as String? ?? '',
    artworkUrl: map['artwork_url'] as String? ?? '',
    mood: map['mood'] as String,
    note: map['note'] as String,
    createdAt: map['created_at'] as String,
  );
}
