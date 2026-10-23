import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:poke_lib/main.dart';

void main() {
  testWidgets('App smoke test renders Pokédex app bar', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: MyApp()));
    expect(find.text('Pokédex'), findsOneWidget);
  });
}

