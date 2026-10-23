import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:poke_lib/core/utils/string_ext.dart';

part 'poke_detail.freezed.dart';
part 'poke_detail.g.dart';

@freezed
abstract class PokeStat with _$PokeStat {
  const factory PokeStat({
    required String name,
    required int value,
  }) = _PokeStat;

  factory PokeStat.fromJson(Map<String, dynamic> json) =>
      _$PokeStatFromJson(json);
}

@freezed
abstract class PokeEvoMember with _$PokeEvoMember {
  const factory PokeEvoMember({
    required int id,
    required String name,
  }) = _PokeEvoMember;

  factory PokeEvoMember.fromJson(Map<String, dynamic> json) =>
      _$PokeEvoMemberFromJson(json);
}

@freezed
abstract class PokeDetail with _$PokeDetail {
  const PokeDetail._();

  const factory PokeDetail({
    required int id,
    required String name,
    required List<String> types,
    required double heightM,
    required double weightKg,
    required List<String> abilities,
    required List<PokeStat> stats,
    required String colorName,
    String? genus,
    String? description,
    String? evolutionChainUrl,
  }) = _PokeDetail;

  int get totalStats => stats.fold(0, (sum, s) => sum + s.value);

  factory PokeDetail.fromJson(Map<String, dynamic> json) =>
      _$PokeDetailFromJson(json);

  factory PokeDetail.fromApi(
    Map<String, dynamic> pokemon,
    Map<String, dynamic> species,
  ) {
    return PokeDetail(
      id: pokemon['id'] as int,
      name: pokemon['name'] as String,
      types: (pokemon['types'] as List)
          .map((typeEntry) => typeEntry['type']['name'] as String)
          .toList(),
      heightM: (pokemon['height'] as int) / 10,
      weightKg: (pokemon['weight'] as int) / 10,
      abilities: (pokemon['abilities'] as List)
          .map((abilityEntry) => (abilityEntry['ability']['name'] as String).replaceAll('-', ' '))
          .toList(),
      stats: (pokemon['stats'] as List)
          .map(
            (statEntry) => PokeStat(
              name: statEntry['stat']['name'] as String,
              value: statEntry['base_stat'] as int,
            ),
          )
          .toList(),
      colorName: species['color']['name'] as String,
      genus: _english(species['genera'] as List, 'genus'),
      description: _english(
        species['flavor_text_entries'] as List,
        'flavor_text',
      )?.replaceAll(RegExp(r'[\n\f]'), ' '),
      evolutionChainUrl: species['evolution_chain']?['url'] as String?,
    );
  }

  static String? _english(List entries, String key) {
    for (final entry in entries) {
      if (entry['language']['name'] == 'en') return entry[key] as String;
    }
    return null;
  }
}

/// Converts the evolution chain tree into sequential stages.
/// Example for Eevee: [[eevee], [vaporeon, jolteon, ...]]
List<List<PokeEvoMember>> parseEvolutionChain(Map<String, dynamic> json) {
  final stages = <List<PokeEvoMember>>[];
  var level = <Map<String, dynamic>>[json['chain'] as Map<String, dynamic>];

  while (level.isNotEmpty) {
    stages.add([
      for (final node in level)
        PokeEvoMember(
          id: (node['species']['url'] as String).lastPathId,
          name: node['species']['name'] as String,
        ),
    ]);
    level = [
      for (final node in level)
        ...(node['evolves_to'] as List).cast<Map<String, dynamic>>(),
    ];
  }
  return stages;
}
