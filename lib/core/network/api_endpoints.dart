class ApiEndpoints {
  static const baseUrl = 'https://pokeapi.co/api/v2';
  static const pokemon = '/pokemon';
  static const pokemonSpecies = '/pokemon-species';
  static const type = '/type';

  static String artwork(int id) =>
      'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png';
}
