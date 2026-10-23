import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:poke_lib/core/network/api_endpoints.dart';
import 'package:poke_lib/core/network/api_error.dart';
import 'package:poke_lib/core/theme/app_theme.dart';
import 'package:poke_lib/core/utils/string_ext.dart';
import 'package:poke_lib/features/poke_detail/repositories/models/poke_detail.dart';

import '../providers/poke_detail_provider.dart';

class PokeEvolutionTab extends ConsumerWidget {
  const PokeEvolutionTab({super.key, required this.id, this.controller});
  final int id;
  final ScrollController? controller;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref
        .watch(pokeEvolutionProvider(id))
        .when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Center(child: Text(friendlyError(error))),
          data: (stages) {
            if (stages.length == 1 && stages.first.length == 1) {
              return const Center(child: Text('Pokémon ini tidak berevolusi'));
            }
            return ListView(
              controller: controller,
              padding: const EdgeInsets.all(24),
              children: [
                for (var stageIndex = 0; stageIndex < stages.length; stageIndex++) ...[
                  if (stageIndex > 0)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Icon(Icons.arrow_downward),
                    ),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      for (final member in stages[stageIndex])
                        _EvoTile(member: member, isCurrent: member.id == id),
                    ],
                  ),
                ],
              ],
            );
          },
        );
  }
}

class _EvoTile extends StatelessWidget {
  const _EvoTile({required this.member, required this.isCurrent});
  final PokeEvoMember member;
  final bool isCurrent;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final radius = BorderRadius.circular(AppTheme.radius);

    return InkWell(
      borderRadius: radius,
      onTap: isCurrent ? null : () => context.push('/pokemon/${member.id}'),
      child: Container(
        width: 104,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: radius,
          border: isCurrent
              ? Border.all(color: scheme.primary, width: 2)
              : Border.all(color: scheme.outlineVariant),
        ),
        child: Column(
          children: [
            CachedNetworkImage(
              imageUrl: ApiEndpoints.artwork(member.id),
              width: 80,
              height: 80,
              fit: BoxFit.contain,
              errorWidget: (_, _, _) => const Icon(Icons.broken_image),
            ),
            Text(
              '#${member.id.toString().padLeft(3, '0')}',
              style: TextStyle(fontSize: 11, color: scheme.onSurfaceVariant),
            ),
            Text(
              member.name.prettified,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
