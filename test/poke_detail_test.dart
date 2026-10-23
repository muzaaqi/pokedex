import 'package:flutter_test/flutter_test.dart';
import 'package:poke_lib/features/poke_detail/repositories/models/poke_detail.dart';

void main() {
  final pokemon = <String, dynamic>{
    'id': 1,
    'name': 'bulbasaur',
    'height': 7,
    'weight': 69,
    'types': [
      {
        'type': {'name': 'grass'},
      },
      {
        'type': {'name': 'poison'},
      },
    ],
    'abilities': [
      {
        'ability': {'name': 'overgrow'},
      },
    ],
    'stats': [
      {
        'base_stat': 45,
        'stat': {'name': 'hp'},
      },
      {
        'base_stat': 49,
        'stat': {'name': 'attack'},
      },
    ],
  };
  final species = <String, dynamic>{
    'color': {'name': 'green'},
    'evolution_chain': {'url': 'https://pokeapi.co/api/v2/evolution-chain/1/'},
    'genera': [
      {
        'genus': 'Seed Pokémon',
        'language': {'name': 'en'},
      },
    ],
    'flavor_text_entries': [
      {
        'flavor_text': 'A strange seed\nwas planted.',
        'language': {'name': 'en'},
      },
    ],
  };

  test('PokeDetail.fromApi parses all fields correctly', () {
    final detail = PokeDetail.fromApi(pokemon, species);
    expect(detail.id, 1);
    expect(detail.types, ['grass', 'poison']);
    expect(detail.heightM, 0.7);
    expect(detail.weightKg, 6.9);
    expect(detail.colorName, 'green');
    expect(detail.genus, 'Seed Pokémon');
    expect(detail.description, 'A strange seed was planted.');
    expect(detail.totalStats, 94);
    expect(detail.evolutionChainUrl, endsWith('/evolution-chain/1/'));
  });

  test('PokeDetail.fromJson and toJson round-trip serialization works', () {
    final detail = PokeDetail.fromApi(pokemon, species);
    final json = detail.toJson();
    final restored = PokeDetail.fromJson(json);
    expect(restored, equals(detail));
  });

  test('parseEvolutionChain handles branching stages', () {
    final chain = <String, dynamic>{
      'chain': {
        'species': {
          'name': 'eevee',
          'url': 'https://pokeapi.co/api/v2/pokemon-species/133/',
        },
        'evolves_to': [
          {
            'species': {
              'name': 'vaporeon',
              'url': 'https://pokeapi.co/api/v2/pokemon-species/134/',
            },
            'evolves_to': [],
          },
          {
            'species': {
              'name': 'jolteon',
              'url': 'https://pokeapi.co/api/v2/pokemon-species/135/',
            },
            'evolves_to': [],
          },
        ],
      },
    };
    final stages = parseEvolutionChain(chain);
    expect(stages.length, 2);
    expect(stages[0].single.id, 133);
    expect(stages[1].map((member) => member.name), ['vaporeon', 'jolteon']);
  });
}
