import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'poke_preview.freezed.dart';

@freezed
abstract class PokePreview with _$PokePreview {
  const factory PokePreview({
    required String name,
    required Color color,
  }) = _PokePreview;
}
