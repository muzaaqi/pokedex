import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:poke_lib/features/poke_detail/repositories/models/poke_detail.dart';
import 'package:poke_lib/features/poke_detail/screens/poke_detail_screen.dart';
import 'package:poke_lib/features/poke_detail/screens/providers/poke_detail_provider.dart';

void main() {
  testWidgets('PokeDetailScreen renders draggable drawer with drag handle and tabs', (
    WidgetTester tester,
  ) async {
    const fakeDetail = PokeDetail(
      id: 25,
      name: 'pikachu',
      types: ['electric'],
      heightM: 0.4,
      weightKg: 6.0,
      colorName: 'yellow',
      genus: 'Mouse Pokémon',
      description: 'When it is angered, it discharges electricity.',
      abilities: ['static', 'lightning-rod'],
      stats: [
        PokeStat(name: 'hp', value: 35),
        PokeStat(name: 'attack', value: 55),
        PokeStat(name: 'defense', value: 40),
        PokeStat(name: 'special-attack', value: 50),
        PokeStat(name: 'special-defense', value: 50),
        PokeStat(name: 'speed', value: 90),
      ],
      evolutionChainUrl: null,
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          pokeDetailProvider(25).overrideWith((ref) => Future.value(fakeDetail)),
          pokeEvolutionProvider(25).overrideWith((ref) => Future.value([])),
        ],
        child: const MaterialApp(
          home: PokeDetailScreen(id: 25, name: 'Pikachu'),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Verify DraggableScrollableSheet exists
    expect(find.byType(DraggableScrollableSheet), findsOneWidget);

    // Verify tabs exist
    expect(find.text('About'), findsOneWidget);
    expect(find.text('Stats'), findsOneWidget);
    expect(find.text('Evolution'), findsOneWidget);

    // Verify description in About tab
    expect(find.text('When it is angered, it discharges electricity.'), findsOneWidget);

    // Drag up from the About tab content
    await tester.drag(find.text('When it is angered, it discharges electricity.'), const Offset(0, -300));
    await tester.pumpAndSettle();

    // Switch to Stats tab
    await tester.tap(find.text('Stats'));
    await tester.pumpAndSettle();

    expect(find.text('Speed'), findsOneWidget);
    expect(find.text('90'), findsOneWidget);
  });
}
