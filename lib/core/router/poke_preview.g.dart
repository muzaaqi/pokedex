// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'poke_preview.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PokePreview _$PokePreviewFromJson(Map<String, dynamic> json) => _PokePreview(
  name: json['name'] as String,
  color: const _ColorConverter().fromJson((json['color'] as num).toInt()),
);

Map<String, dynamic> _$PokePreviewToJson(_PokePreview instance) =>
    <String, dynamic>{
      'name': instance.name,
      'color': const _ColorConverter().toJson(instance.color),
    };
