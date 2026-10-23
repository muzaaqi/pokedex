import 'package:flutter/material.dart';
import 'package:poke_lib/core/utils/string_ext.dart';

class PokeFilterBar extends StatelessWidget {
  const PokeFilterBar({
    super.key,
    required this.selectedType,
    required this.favoritesOnly,
    required this.onTypeChanged,
    required this.onFavoritesChanged,
  });

  final String? selectedType;
  final bool favoritesOnly;
  final ValueChanged<String?> onTypeChanged;
  final ValueChanged<bool> onFavoritesChanged;

  static const types = [
    'normal',
    'fire',
    'water',
    'electric',
    'grass',
    'ice',
    'fighting',
    'poison',
    'ground',
    'flying',
    'psychic',
    'bug',
    'rock',
    'ghost',
    'dragon',
    'dark',
    'steel',
    'fairy',
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            FilterChip(
              avatar: const Icon(Icons.favorite, size: 16),
              label: const Text('Favorites'),
              selected: favoritesOnly,
              onSelected: onFavoritesChanged,
            ),
            for (final typeName in types)
              Padding(
                padding: const EdgeInsets.only(left: 8),
                child: FilterChip(
                  label: Text(typeName.capitalized),
                  selected: selectedType == typeName,
                  onSelected: (isSelected) =>
                      onTypeChanged(isSelected ? typeName : null),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
