import 'package:poke_lib/features/poke_list/repositories/models/poke_item.dart';

enum PokeSort { number, nameAsc, nameDesc }

String _normalize(String input) =>
    input.toLowerCase().replaceAll('-', ' ').trim();

List<PokeItem> filterPokemon(
  List<PokeItem> items, {
  String query = '',
  Set<int>? typeIds,
  Set<int>? favoriteIds,
}) {
  final normalizedQuery = _normalize(query);
  return items.where((pokemon) {
    if (typeIds != null && !typeIds.contains(pokemon.id)) return false;
    if (favoriteIds != null && !favoriteIds.contains(pokemon.id)) return false;
    if (normalizedQuery.isEmpty) return true;
    return _normalize(pokemon.name).contains(normalizedQuery) ||
        pokemon.id.toString() == normalizedQuery;
  }).toList();
}

List<PokeItem> sortPokemon(List<PokeItem> items, PokeSort sort) {
  final sorted = [...items];
  switch (sort) {
    case PokeSort.number:
      sorted.sort((first, second) => first.id.compareTo(second.id));
    case PokeSort.nameAsc:
      sorted.sort((first, second) => first.name.compareTo(second.name));
    case PokeSort.nameDesc:
      sorted.sort((first, second) => second.name.compareTo(first.name));
  }
  return sorted;
}
