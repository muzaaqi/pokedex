import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:poke_lib/core/network/api_endpoints.dart';
import 'package:poke_lib/core/network/dio_client.dart';
import 'package:poke_lib/core/utils/string_ext.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models/poke_item.dart';

class PokeListRepository {
  PokeListRepository(this._dio);
  final Dio _dio;

  static const _cacheKey = 'poke_list_cache_v1';
  static const _cacheTimeKey = 'poke_list_cache_time_v1';
  static const _maxAge = Duration(days: 7);

  /// All Pokémon names. Cached locally to avoid refetching on every app launch.
  Future<List<PokeItem>> fetchList({int limit = 2000}) async {
    final prefs = await SharedPreferences.getInstance();
    final cached = prefs.getString(_cacheKey);
    final savedAt = prefs.getInt(_cacheTimeKey);

    if (cached != null && savedAt != null) {
      final age = DateTime.now().millisecondsSinceEpoch - savedAt;
      if (age < _maxAge.inMilliseconds) {
        try {
          return _parse(jsonDecode(cached) as List);
        } catch (_) {
          // Cache corrupted, fallback to network fetch
        }
      }
    }

    final response = await _dio.get(
      ApiEndpoints.pokemon,
      queryParameters: {'limit': limit, 'offset': 0},
    );
    final results = response.data['results'] as List;
    await prefs.setString(_cacheKey, jsonEncode(results));
    await prefs.setInt(_cacheTimeKey, DateTime.now().millisecondsSinceEpoch);
    return _parse(results);
  }

  Future<void> clearListCache() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_cacheKey);
    await prefs.remove(_cacheTimeKey);
  }

  /// Pokémon IDs with a given type. Types are not present in the list endpoint,
  /// so type filtering uses the /type/{name} endpoint.
  Future<Set<int>> fetchTypeMembers(String type) async {
    final response = await _dio.get('${ApiEndpoints.type}/$type');
    return (response.data['pokemon'] as List)
        .map((pokemonEntry) => (pokemonEntry['pokemon']['url'] as String).lastPathId)
        .where((id) => id < 10000)
        .toSet();
  }

  // IDs above 10000 are alternate forms (mega, regional, etc.)
  // without their own species entries, so they are filtered out.
  List<PokeItem> _parse(List results) => results
      .map((rawItem) => PokeItem.fromJson(rawItem as Map<String, dynamic>))
      .where((pokemon) => pokemon.id < 10000)
      .toList();
}

final pokeListRepositoryProvider = Provider<PokeListRepository>((ref) {
  return PokeListRepository(ref.watch(dioProvider));
});
