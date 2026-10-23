class PokeSummary {
  const PokeSummary({
    required this.id,
    required this.types,
    required this.heightM,
    required this.weightKg,
    required this.colorName,
  });

  final int id;
  final List<String> types;
  final double heightM;
  final double weightKg;
  final String colorName;

  factory PokeSummary.fromJson(
    Map<String, dynamic> pokemon,
    Map<String, dynamic> species,
  ) {
    return PokeSummary(
      id: pokemon['id'] as int,
      types: (pokemon['types'] as List)
          .map((typeEntry) => typeEntry['type']['name'] as String)
          .toList(),
      heightM: (pokemon['height'] as int) / 10,
      weightKg: (pokemon['weight'] as int) / 10,
      colorName: species['color']['name'] as String,
    );
  }
}
