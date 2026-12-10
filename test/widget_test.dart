import 'package:flutter_test/flutter_test.dart';
import 'package:kazescape_2014/app.dart';

void main() {
  testWidgets('KazeScape displays login page', (tester) async {
    await tester.pumpWidget(const KazeScapeApp());

    expect(find.text('KazeScape'), findsOneWidget);
    expect(find.text('Welcome back.'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
  });

  testWidgets('Login navigates to home page', (tester) async {
    await tester.pumpWidget(const KazeScapeApp());

    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    expect(find.text('Explore the music'), findsOneWidget);
    expect(find.text('Matsuri'), findsOneWidget);
  });

  testWidgets('Song detail receives song data', (tester) async {
    await tester.pumpWidget(const KazeScapeApp());

    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Matsuri'));
    await tester.pumpAndSettle();

    expect(find.text('Matsuri'), findsOneWidget);
    expect(find.text('LOVE ALL SERVE ALL'), findsOneWidget);
    expect(find.text('Uplifting'), findsOneWidget);
  });
}
