import 'package:flutter_test/flutter_test.dart';
import 'package:poke_lib/features/poke_list/repositories/models/poke_item.dart';
import 'package:poke_lib/features/poke_list/screens/poke_filters.dart';

PokeItem p(int id, String name) =>
    PokeItem(name: name, url: 'https://pokeapi.co/api/v2/pokemon/$id/');

void main() {
  final items = [p(25, 'pikachu'), p(1, 'bulbasaur'), p(122, 'mr-mime')];

  test('cari berdasarkan nama sebagian', () {
    expect(filterPokemon(items, query: 'pika').map((e) => e.id), [25]);
  });

  test('tanda hubung diabaikan', () {
    expect(filterPokemon(items, query: 'mr mime').map((e) => e.id), [122]);
  });

  test('cari berdasarkan nomor persis', () {
    expect(filterPokemon(items, query: '25').map((e) => e.id), [25]);
  });

  test('filter tipe dan favorit digabung', () {
    final r = filterPokemon(items, typeIds: {1, 25}, favoriteIds: {25});
    expect(r.map((e) => e.id), [25]);
  });

  test('sort nomor dan nama', () {
    expect(sortPokemon(items, PokeSort.number).map((e) => e.id), [1, 25, 122]);
    expect(sortPokemon(items, PokeSort.nameDesc).first.name, 'pikachu');
  });
}
