import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:poke_lib/core/providers/favorites_provider.dart';
import 'package:poke_lib/core/widgets/poke_favorite_button.dart';

void main() {
  testWidgets('PokeFavoriteButton renders circular wrapper with heart icon and toggles favorite', (
    WidgetTester tester,
  ) async {
    final container = ProviderContainer();

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(
          home: Scaffold(
            body: Center(
              child: PokeFavoriteButton(
                id: 25,
                size: 36,
              ),
            ),
          ),
        ),
      ),
    );

    // Initial state: not favorited (Icons.favorite_border)
    expect(find.byType(PokeFavoriteButton), findsOneWidget);
    expect(find.byIcon(Icons.favorite_border), findsOneWidget);
    expect(find.byIcon(Icons.favorite), findsNothing);

    // Tap to favorite
    await tester.tap(find.byType(PokeFavoriteButton));
    await tester.pumpAndSettle();

    // Favorited state: Icons.favorite is active
    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(find.byIcon(Icons.favorite_border), findsNothing);
    expect(container.read(favoritesProvider).contains(25), isTrue);

    // Tap again to unfavorite
    await tester.tap(find.byType(PokeFavoriteButton));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.favorite_border), findsOneWidget);
    expect(find.byIcon(Icons.favorite), findsNothing);
    expect(container.read(favoritesProvider).contains(25), isFalse);
  });
}
