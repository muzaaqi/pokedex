import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:poke_lib/core/network/api_endpoints.dart';
import 'package:poke_lib/core/network/dio_client.dart';

import 'models/poke_detail.dart';

class PokeDetailRepository {
  PokeDetailRepository(this._dio);
  final Dio _dio;

  Future<PokeDetail> fetchDetail(int id) async {
    final results = await Future.wait([
      _dio.get('${ApiEndpoints.pokemon}/$id'),
      _dio.get('${ApiEndpoints.pokemonSpecies}/$id'),
    ]);
    return PokeDetail.fromJson(
      results[0].data as Map<String, dynamic>,
      results[1].data as Map<String, dynamic>,
    );
  }

  /// URL absolut mengabaikan baseUrl Dio, jadi aman dipakai langsung.
  Future<List<List<PokeEvoMember>>> fetchEvolution(String chainUrl) async {
    final res = await _dio.get(chainUrl);
    return parseEvolutionChain(res.data as Map<String, dynamic>);
  }
}

final pokeDetailRepositoryProvider = Provider<PokeDetailRepository>((ref) {
  return PokeDetailRepository(ref.watch(dioProvider));
});
