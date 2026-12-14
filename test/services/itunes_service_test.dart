import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kazescape_2014/services/itunes_service.dart';

void main() {
  group('ItunesService Unit Tests', () {
    test('Returns a list of songs when HTTP status is 200', () async {
      final mockClient = MockClient((request) async {
        expect(request.url.queryParameters['term'], 'Fujii Kaze');
        expect(request.url.queryParameters['entity'], 'song');
        expect(request.url.queryParameters['limit'], '20');

        return http.Response(
          jsonEncode({
            'resultCount': 1,
            'results': [
              {
                'trackId': 12345,
                'trackName': 'Matsuri',
                'artistName': 'Fujii Kaze',
                'collectionName': 'LOVE ALL SERVE ALL',
                'artworkUrl100': 'https://example.com/artwork.jpg',
                'releaseDate': '2022-03-21T12:00:00Z',
                'primaryGenreName': 'J-Pop',
              },
            ],
          }),
          200,
        );
      });

      final service = ItunesService(client: mockClient);
      final songs = await service.searchSongs('Fujii Kaze');

      expect(songs.length, 1);
      expect(songs.first.trackName, 'Matsuri');
      expect(songs.first.artistName, 'Fujii Kaze');
      expect(songs.first.collectionName, 'LOVE ALL SERVE ALL');
      expect(songs.first.genre, 'J-Pop');
    });

    test('Returns an empty list when no songs are found', () async {
      final mockClient = MockClient((request) async {
        return http.Response(
          jsonEncode({'resultCount': 0, 'results': []}),
          200,
        );
      });

      final service = ItunesService(client: mockClient);
      final songs = await service.searchSongs('Unknown Song');

      expect(songs, isEmpty);
    });

    test('Throws an exception when HTTP status is not 200', () async {
      final mockClient = MockClient((request) async {
        return http.Response('Server Error', 500);
      });

      final service = ItunesService(client: mockClient);

      expect(
        () => service.searchSongs('Fujii Kaze'),
        throwsA(predicate((error) => error.toString().contains('HTTP 500'))),
      );
    });

    test('Throws an exception when response JSON is invalid', () async {
      final mockClient = MockClient((request) async {
        return http.Response('Invalid JSON', 200);
      });

      final service = ItunesService(client: mockClient);

      expect(
        () => service.searchSongs('Fujii Kaze'),
        throwsA(
          predicate(
            (error) => error.toString().contains('Invalid response received'),
          ),
        ),
      );
    });
  });
}
