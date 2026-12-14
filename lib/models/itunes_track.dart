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
      trackId: json['trackId'] ?? 0,
      trackName: json['trackName'] ?? 'Unknown Track',
      artistName: json['artistName'] ?? 'Unknown Artist',
      collectionName: json['collectionName'] ?? 'Unknown Album',
      artworkUrl: json['artworkUrl100'] ?? '',
      releaseDate: json['releaseDate'] ?? '',
      genre: json['primaryGenreName'] ?? 'Unknown Genre',
    );
  }
}
