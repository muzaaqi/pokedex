import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:poke_lib/features/poke_detail/repositories/models/poke_detail.dart';
import 'package:poke_lib/features/poke_detail/repositories/poke_detail_repository.dart';

final pokeDetailProvider = FutureProvider.family<PokeDetail, int>((ref, id) {
  return ref.watch(pokeDetailRepositoryProvider).fetchDetail(id);
});

final pokeEvolutionProvider =
    FutureProvider.family<List<List<PokeEvoMember>>, int>((ref, id) async {
      final repo = ref.watch(pokeDetailRepositoryProvider);
      final detail = await ref.watch(pokeDetailProvider(id).future);
      final url = detail.evolutionChainUrl;
      if (url == null) {
        return [
          [PokeEvoMember(id: detail.id, name: detail.name)],
        ];
      }
      return repo.fetchEvolution(url);
    });
