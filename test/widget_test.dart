import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:kazescape_2014/models/song.dart';
import 'package:kazescape_2014/pages/auth/login_page.dart';
import 'package:kazescape_2014/pages/auth/register_page.dart';
import 'package:kazescape_2014/pages/detail/song_detail_page.dart';
import 'package:kazescape_2014/providers/favorites_provider.dart';

void main() {
  group('Login Page Tests', () {
    testWidgets('KazeScape displays login page', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: LoginPage()));

      expect(find.text('KazeScape'), findsOneWidget);
      expect(find.text('Welcome back.'), findsOneWidget);
      expect(find.text('Sign in'), findsOneWidget);
      expect(find.text('Email address'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);
    });

    testWidgets('Login validates empty fields', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: LoginPage()));

      await tester.tap(find.text('Sign in'));
      await tester.pump();

      expect(find.text('Email address is required.'), findsOneWidget);

      // Firebase tidak dipanggil karena validasi gagal.
    });
  });

  group('Register Page Tests', () {
    testWidgets('Register page displays required fields', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: RegisterPage()));

      expect(find.text('Begin your journey.'), findsOneWidget);
      expect(find.text('Your name'), findsOneWidget);
      expect(find.text('Email address'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);
      expect(
        find.widgetWithText(FilledButton, 'Create account'),
        findsOneWidget,
      );
    });
  });

  group('Song Detail Tests', () {
    testWidgets('Song detail receives song data', (tester) async {
      const song = Song(
        id: '001',
        title: 'Matsuri',
        album: 'LOVE ALL SERVE ALL',
        description: 'A celebration of life, love, and gratitude.',
        mood: 'Uplifting',
        artworkUrl: 'https://example.com/matsuri.jpg',
      );

      await tester.pumpWidget(
        ChangeNotifierProvider(
          create: (_) => FavoritesProvider(),
          child: const MaterialApp(home: SongDetailPage(song: song)),
        ),
      );

      await tester.pump();

      expect(find.text('Matsuri'), findsOneWidget);
      expect(find.text('LOVE ALL SERVE ALL'), findsOneWidget);
      expect(find.text('Uplifting'), findsOneWidget);
      expect(find.text('About this song'), findsOneWidget);
    });
  });
}
