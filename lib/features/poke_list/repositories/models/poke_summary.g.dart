// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'poke_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PokeSummary _$PokeSummaryFromJson(Map<String, dynamic> json) => _PokeSummary(
  id: (json['id'] as num).toInt(),
  types: (json['types'] as List<dynamic>).map((e) => e as String).toList(),
  heightM: (json['heightM'] as num).toDouble(),
  weightKg: (json['weightKg'] as num).toDouble(),
  colorName: json['colorName'] as String,
);

Map<String, dynamic> _$PokeSummaryToJson(_PokeSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'types': instance.types,
      'heightM': instance.heightM,
      'weightKg': instance.weightKg,
      'colorName': instance.colorName,
    };
