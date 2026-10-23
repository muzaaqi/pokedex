import 'package:poke_lib/core/utils/string_ext.dart';

class PokeStat {
  const PokeStat({required this.name, required this.value});
  final String name;
  final int value;
}

class PokeEvoMember {
  const PokeEvoMember({required this.id, required this.name});
  final int id;
  final String name;
}

class PokeDetail {
  const PokeDetail({
    required this.id,
    required this.name,
    required this.types,
    required this.heightM,
    required this.weightKg,
    required this.abilities,
    required this.stats,
    required this.colorName,
    required this.genus,
    required this.description,
    required this.evolutionChainUrl,
  });

  final int id;
  final String name;
  final List<String> types;
  final double heightM;
  final double weightKg;
  final List<String> abilities;
  final List<PokeStat> stats;
  final String colorName;
  final String? genus;
  final String? description;
  final String? evolutionChainUrl;

  int get totalStats => stats.fold(0, (sum, s) => sum + s.value);

  factory PokeDetail.fromJson(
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
