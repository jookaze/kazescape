import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kazescape_2014/services/itunes_service.dart';
import 'package:kazescape_2014/widgets/song_picker_dialog.dart';

void main() {
  testWidgets('song picker searches again when the query changes', (
    tester,
  ) async {
    final searchedTerms = <String>[];
    final client = MockClient((request) async {
      final term = request.url.queryParameters['term']!;
      searchedTerms.add(term);

      final title = term == 'Fujii Kaze' ? 'Matsuri' : 'Kirari';

      return http.Response(
        jsonEncode({
          'resultCount': 1,
          'results': [
            {
              'trackId': term == 'Fujii Kaze' ? 1 : 2,
              'trackName': title,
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
    final service = ItunesService(client: client);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: SongPickerDialog(service: service)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Matsuri'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Kirari');
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();

    expect(searchedTerms, contains('Kirari'));
    expect(
      find.byWidgetPredicate(
        (widget) => widget is Text && widget.data == 'Kirari',
      ),
      findsOneWidget,
    );
    expect(find.text('Matsuri'), findsNothing);

    await tester.pumpWidget(const SizedBox.shrink());
    service.dispose();
  });
}
