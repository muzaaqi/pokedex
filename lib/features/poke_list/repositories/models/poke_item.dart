import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/api_endpoints.dart';

part 'poke_item.freezed.dart';
part 'poke_item.g.dart';

@freezed
abstract class PokeItem with _$PokeItem {
  const PokeItem._();

  const factory PokeItem({required String name, required String url}) =
      _PokeItem;

  factory PokeItem.fromJson(Map<String, dynamic> json) =>
      _$PokeItemFromJson(json);

  int get id =>
      int.parse(url.split('/').where((segment) => segment.isNotEmpty).last);
  String get imageUrl => ApiEndpoints.artwork(id);
}
