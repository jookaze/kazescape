class JournalEntry {
  final int? id;
  final String title;
  final String songName;
  final String mood;
  final String note;
  final String createdAt;

  const JournalEntry({
    this.id,
    required this.title,
    required this.songName,
    required this.mood,
    required this.note,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'song_name': songName,
      'mood': mood,
      'note': note,
      'created_at': createdAt,
    };
  }

  factory JournalEntry.fromMap(Map<String, dynamic> map) {
    return JournalEntry(
      id: map['id'] as int?,
      title: map['title'] as String,
      songName: map['song_name'] as String,
      mood: map['mood'] as String,
      note: map['note'] as String,
      createdAt: map['created_at'] as String,
    );
  }
}
