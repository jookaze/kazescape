import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/itunes_track.dart';

class ItunesService {
  static const String _baseUrl = 'https://itunes.apple.com/search';

  final http.Client _client;

  ItunesService({http.Client? client}) : _client = client ?? http.Client();

  void dispose() => _client.close();

  Future<List<ItunesTrack>> searchSongs(String keyword) async {
    final uri = Uri.parse(_baseUrl).replace(
      queryParameters: {'term': keyword, 'entity': 'song', 'limit': '20'},
    );

    try {
      final response = await _client
          .get(uri)
          .timeout(const Duration(seconds: 15));

      if (response.statusCode != 200) {
        throw Exception('Failed to load songs. HTTP ${response.statusCode}');
      }

      final Map<String, dynamic> data = jsonDecode(response.body);
      final List<dynamic> results = data['results'] ?? [];

      return results
          .map((item) => ItunesTrack.fromJson(item as Map<String, dynamic>))
          .toList();
    } on TimeoutException {
      throw Exception('The music service took too long to respond.');
    } on http.ClientException {
      throw Exception('Unable to connect to the music service.');
    } on FormatException {
      throw Exception('Invalid response received from the music service.');
    }
  }
}
