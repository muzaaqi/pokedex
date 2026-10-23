import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:poke_lib/features/poke_list/repositories/models/poke_item.dart';
import 'package:poke_lib/features/poke_list/repositories/poke_list_repository.dart';

final pokeListProvider = FutureProvider<List<PokeItem>>((ref) {
  return ref.watch(pokeListRepositoryProvider).fetchList();
});

final pokeTypeMembersProvider = FutureProvider.family<Set<int>, String>((
  ref,
  type,
) {
  return ref.watch(pokeListRepositoryProvider).fetchTypeMembers(type);
});
