import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/main.dart';
import 'package:southsea_cinema/views/movie_listing.dart';
import 'package:southsea_cinema/screens/settings_screen.dart';

void main() {
  testWidgets('Basic app loading test', (WidgetTester tester) async {
    await tester.pumpWidget(const SouthseaCinemaApp());
    expect(find.text('Southsea Cinema'), findsOneWidget);
  });

  group('App smoke tests', () {
    testWidgets('App displays home screen', (WidgetTester tester) async {
      await tester.pumpWidget(const SouthseaCinemaApp());
      expect(find.text('Southsea Cinema'), findsOneWidget);
    });

    testWidgets('Navigation drawer opens from home screen',
        (WidgetTester tester) async {
      await tester.pumpWidget(const SouthseaCinemaApp());
      await tester.tap(find.byTooltip('Open navigation menu'));
      await tester.pumpAndSettle();

      expect(find.text('Movie Listing'), findsOneWidget);
    });

    testWidgets('Settings drawer item opens settings screen',
        (WidgetTester tester) async {
      await tester.pumpWidget(const SouthseaCinemaApp());
      await tester.tap(find.byTooltip('Open navigation menu'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Settings'));
      await tester.pumpAndSettle();

      expect(find.byType(SettingsScreen), findsOneWidget);
      expect(find.text('Settings Screen'), findsOneWidget);
    });

    testWidgets('Tapping Order navigates to MovieListing',
        (WidgetTester tester) async {
      await tester.pumpWidget(const SouthseaCinemaApp());
      await tester.tap(find.text('Order').first);
      await tester.pumpAndSettle();
      expect(find.byType(MovieListing), findsOneWidget);
      expect(find.text('Ponyo (2008) (U)'), findsOneWidget);
    });
    testWidgets('Displays movie listing', (WidgetTester tester) async {
      await tester.pumpWidget(const SouthseaCinemaApp());
      expect(find.text('Howls Moving Castle'), findsOneWidget);
      expect(find.text('Princess Mononoke'), findsOneWidget);
    });

    testWidgets(
      'Displays booking buttons',
      (WidgetTester tester) async {
        await tester.pumpWidget(const SouthseaCinemaApp());

        expect(find.text('Order'), findsNWidgets(2));
      },
    );
  });
}
