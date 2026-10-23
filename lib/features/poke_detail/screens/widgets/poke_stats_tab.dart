import 'package:flutter/material.dart';
import 'package:poke_lib/features/poke_detail/repositories/models/poke_detail.dart';

class PokeStatsTab extends StatelessWidget {
  const PokeStatsTab({super.key, required this.detail, this.controller});
  final PokeDetail detail;
  final ScrollController? controller;

  static const _labels = {
    'hp': 'HP',
    'attack': 'Attack',
    'defense': 'Defense',
    'special-attack': 'Sp. Atk',
    'special-defense': 'Sp. Def',
    'speed': 'Speed',
  };

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return ListView(
      controller: controller,
      padding: const EdgeInsets.all(24),
      children: [
        for (final stat in detail.stats)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Row(
              children: [
                SizedBox(
                  width: 70,
                  child: Text(
                    _labels[stat.name] ?? stat.name,
                    style: TextStyle(color: scheme.onSurfaceVariant),
                  ),
                ),
                SizedBox(
                  width: 36,
                  child: Text(
                    '${stat.value}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: (stat.value / 255).clamp(0.0, 1.0),
                      minHeight: 8,
                      color: scheme.primary,
                      backgroundColor: scheme.primaryContainer,
                    ),
                  ),
                ),
              ],
            ),
          ),
        const Divider(height: 24),
        Row(
          children: [
            const SizedBox(
              width: 70,
              child: Text('Total', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            Text(
              '${detail.totalStats}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ],
    );
  }
}