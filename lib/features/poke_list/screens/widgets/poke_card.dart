import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:poke_lib/core/network/api_error.dart';
import 'package:poke_lib/core/providers/favorites_provider.dart';
import 'package:poke_lib/core/router/poke_preview.dart';
import 'package:poke_lib/core/theme/poke_colors.dart';
import 'package:poke_lib/core/utils/string_ext.dart';
import 'package:poke_lib/core/widgets/poke_skeleton.dart';
import 'package:poke_lib/core/widgets/poke_type_badge.dart';
import 'package:poke_lib/features/poke_detail/screens/providers/poke_detail_provider.dart';
import 'package:poke_lib/features/poke_list/repositories/models/poke_item.dart';

class PokeCard extends ConsumerWidget {
  const PokeCard({super.key, required this.item});
  final PokeItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(pokeDetailProvider(item.id));
    final detail = async.asData?.value;
    final isFav = ref.watch(
      favoritesProvider.select((s) => s.contains(item.id)),
    );

    final color = detail == null
        ? Colors.blueGrey
        : PokeColors.of(detail.colorName);

    return Card(
      color: color,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push(
          '/pokemon/${item.id}',
          extra: PokePreview(name: item.name, color: color),
        ),
        child: Stack(
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 136),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '#${item.id.toString().padLeft(3, '0')}',
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            item.name.prettified,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          if (detail != null) ...[
                            Wrap(
                              spacing: 6,
                              runSpacing: 4,
                              children: [
                                for (final t in detail.types)
                                  PokeTypeBadge(type: t),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '${detail.heightM} m  ·  ${detail.weightKg} kg',
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ] else if (async.hasError)
                            _CardError(
                              message: friendlyError(async.error!),
                              onRetry: () =>
                                  ref.invalidate(pokeDetailProvider(item.id)),
                            )
                          else ...const [
                            Row(
                              children: [
                                PokeSkeleton(width: 56, height: 22, radius: 20),
                                SizedBox(width: 6),
                                PokeSkeleton(width: 56, height: 22, radius: 20),
                              ],
                            ),
                            SizedBox(height: 6),
                            PokeSkeleton(width: 110, height: 12),
                          ],
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Hero(
                      tag: 'poke-${item.id}',
                      child: CachedNetworkImage(
                        imageUrl: item.imageUrl,
                        width: 104,
                        height: 104,
                        fit: BoxFit.contain,
                        errorWidget: (_, _, _) => const Icon(
                          Icons.broken_image,
                          color: Colors.white54,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 2,
              right: 0,
              child: IconButton(
                visualDensity: VisualDensity.compact,
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: Colors.white,
                ),
                onPressed: () =>
                    ref.read(favoritesProvider.notifier).toggle(item.id),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CardError extends StatelessWidget {
  const _CardError({required this.message, required this.onRetry});
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Flexible(
          child: Text(
            message,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ),
        IconButton(
          visualDensity: VisualDensity.compact,
          icon: const Icon(Icons.refresh, color: Colors.white),
          onPressed: onRetry,
        ),
      ],
    );
  }
}
