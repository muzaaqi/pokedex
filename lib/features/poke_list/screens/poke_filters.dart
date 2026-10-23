import 'package:poke_lib/features/poke_list/repositories/models/poke_item.dart';

enum PokeSort { number, nameAsc, nameDesc }

String _normalize(String s) => s.toLowerCase().replaceAll('-', ' ').trim();

List<PokeItem> filterPokemon(
  List<PokeItem> items, {
  String query = '',
  Set<int>? typeIds,
  Set<int>? favoriteIds,
}) {
  final q = _normalize(query);
  return items.where((p) {
    if (typeIds != null && !typeIds.contains(p.id)) return false;
    if (favoriteIds != null && !favoriteIds.contains(p.id)) return false;
    if (q.isEmpty) return true;
    return _normalize(p.name).contains(q) || p.id.toString() == q;
  }).toList();
}

List<PokeItem> sortPokemon(List<PokeItem> items, PokeSort sort) {
  final sorted = [...items];
  switch (sort) {
    case PokeSort.number:
      sorted.sort((a, b) => a.id.compareTo(b.id));
    case PokeSort.nameAsc:
      sorted.sort((a, b) => a.name.compareTo(b.name));
    case PokeSort.nameDesc:
      sorted.sort((a, b) => b.name.compareTo(a.name));
  }
  return sorted;
}
