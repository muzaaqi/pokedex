import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'poke_preview.freezed.dart';
part 'poke_preview.g.dart';

class _ColorConverter implements JsonConverter<Color, int> {
  const _ColorConverter();

  @override
  Color fromJson(int json) => Color(json);

  @override
  int toJson(Color object) => object.toARGB32();
}

@freezed
abstract class PokePreview with _$PokePreview {
  const factory PokePreview({
    required String name,
    @_ColorConverter() required Color color,
  }) = _PokePreview;

  factory PokePreview.fromJson(Map<String, dynamic> json) =>
      _$PokePreviewFromJson(json);
}
