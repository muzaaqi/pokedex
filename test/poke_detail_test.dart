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

  test('PokeDetail.fromJson membaca semua field', () {
    final d = PokeDetail.fromJson(pokemon, species);
    expect(d.id, 1);
    expect(d.types, ['grass', 'poison']);
    expect(d.heightM, 0.7);
    expect(d.weightKg, 6.9);
    expect(d.colorName, 'green');
    expect(d.genus, 'Seed Pokémon');
    expect(d.description, 'A strange seed was planted.');
    expect(d.totalStats, 94);
    expect(d.evolutionChainUrl, endsWith('/evolution-chain/1/'));
  });

  test('parseEvolutionChain membuat tahap bercabang', () {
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
    expect(stages[1].map((m) => m.name), ['vaporeon', 'jolteon']);
  });
}
