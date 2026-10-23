// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'poke_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PokeStat _$PokeStatFromJson(Map<String, dynamic> json) => _PokeStat(
  name: json['name'] as String,
  value: (json['value'] as num).toInt(),
);

Map<String, dynamic> _$PokeStatToJson(_PokeStat instance) => <String, dynamic>{
  'name': instance.name,
  'value': instance.value,
};

_PokeEvoMember _$PokeEvoMemberFromJson(Map<String, dynamic> json) =>
    _PokeEvoMember(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$PokeEvoMemberToJson(_PokeEvoMember instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

_PokeDetail _$PokeDetailFromJson(Map<String, dynamic> json) => _PokeDetail(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  types: (json['types'] as List<dynamic>).map((e) => e as String).toList(),
  heightM: (json['heightM'] as num).toDouble(),
  weightKg: (json['weightKg'] as num).toDouble(),
  abilities: (json['abilities'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  stats: (json['stats'] as List<dynamic>)
      .map((e) => PokeStat.fromJson(e as Map<String, dynamic>))
      .toList(),
  colorName: json['colorName'] as String,
  genus: json['genus'] as String?,
  description: json['description'] as String?,
  evolutionChainUrl: json['evolutionChainUrl'] as String?,
);

Map<String, dynamic> _$PokeDetailToJson(_PokeDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'types': instance.types,
      'heightM': instance.heightM,
      'weightKg': instance.weightKg,
      'abilities': instance.abilities,
      'stats': instance.stats.map((e) => e.toJson()).toList(),
      'colorName': instance.colorName,
      'genus': instance.genus,
      'description': instance.description,
      'evolutionChainUrl': instance.evolutionChainUrl,
    };
