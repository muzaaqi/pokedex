import 'package:freezed_annotation/freezed_annotation.dart';

part 'poke_summary.freezed.dart';
part 'poke_summary.g.dart';

@freezed
abstract class PokeSummary with _$PokeSummary {
  const PokeSummary._();

  const factory PokeSummary({
    required int id,
    required List<String> types,
    required double heightM,
    required double weightKg,
    required String colorName,
  }) = _PokeSummary;

  factory PokeSummary.fromJson(Map<String, dynamic> json) =>
      _$PokeSummaryFromJson(json);

  factory PokeSummary.fromApi(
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
