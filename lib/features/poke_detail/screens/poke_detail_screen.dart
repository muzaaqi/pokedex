import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:poke_lib/core/network/api_endpoints.dart';
import 'package:poke_lib/core/network/api_error.dart';
import 'package:poke_lib/core/providers/favorites_provider.dart';
import 'package:poke_lib/core/theme/poke_colors.dart';
import 'package:poke_lib/core/utils/string_ext.dart';
import 'package:poke_lib/core/widgets/poke_error_view.dart';
import 'package:poke_lib/core/widgets/poke_type_badge.dart';
import 'package:poke_lib/features/poke_detail/repositories/models/poke_detail.dart';

import 'providers/poke_detail_provider.dart';
import 'widgets/poke_evolution_tab.dart';
import 'widgets/poke_stats_tab.dart';

class PokeDetailScreen extends ConsumerWidget {
  const PokeDetailScreen({super.key, required this.id, this.name, this.color});

  final int id;
  final String? name; // dari kartu; null kalau dibuka lewat deep link
  final Color? color; // warna awal sebelum data detail datang

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(pokeDetailProvider(id));
    final data = detail.asData?.value;
    final isFav = ref.watch(favoritesProvider.select((s) => s.contains(id)));

    final themeColor = data != null
        ? PokeColors.of(data.colorName)
        : (color ?? Colors.blueGrey);
    final title = (data?.name ?? name ?? '').prettified;

    final theme = Theme.of(context).copyWith(
      colorScheme: ColorScheme.fromSeed(
        seedColor: themeColor,
        brightness: Theme.of(context).brightness,
      ),
    );

    return Theme(
      data: theme,
      child: Scaffold(
        backgroundColor: themeColor,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          actions: [
            IconButton(
              icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
              onPressed: () => ref.read(favoritesProvider.notifier).toggle(id),
            ),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        SizedBox(
                          height: 26,
                          child: data == null
                              ? null
                              : Wrap(
                                  spacing: 6,
                                  children: [
                                    for (final t in data.types)
                                      PokeTypeBadge(type: t),
                                  ],
                                ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '#${id.toString().padLeft(3, '0')}',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Hero(
                tag: 'poke-$id',
                child: CachedNetworkImage(
                  imageUrl: ApiEndpoints.artwork(id),
                  height: 200,
                  fit: BoxFit.contain,
                  errorWidget: (_, _, _) => const Icon(
                    Icons.broken_image,
                    size: 80,
                    color: Colors.white54,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Material(
                color: theme.colorScheme.surface,
                clipBehavior: Clip.antiAlias,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),
                child: detail.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (e, _) => PokeErrorView(
                    message: friendlyError(e),
                    onRetry: () => ref.invalidate(pokeDetailProvider(id)),
                  ),
                  data: (d) => DefaultTabController(
                    length: 3,
                    child: Column(
                      children: [
                        const TabBar(
                          tabs: [
                            Tab(text: 'About'),
                            Tab(text: 'Stats'),
                            Tab(text: 'Evolution'),
                          ],
                        ),
                        Expanded(
                          child: TabBarView(
                            children: [
                              _AboutTab(detail: d),
                              PokeStatsTab(detail: d),
                              PokeEvolutionTab(id: id),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AboutTab extends StatelessWidget {
  const _AboutTab({required this.detail});
  final PokeDetail detail;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        if (detail.description != null) ...[
          Text(detail.description!, style: const TextStyle(height: 1.5)),
          const SizedBox(height: 20),
        ],
        if (detail.genus != null) _InfoRow('Species', detail.genus!),
        _InfoRow('Height', '${detail.heightM} m'),
        _InfoRow('Weight', '${detail.weightKg} kg'),
        _InfoRow(
          'Abilities',
          detail.abilities.map((a) => a.prettified).join(', '),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.label, this.value);
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90,
            child: Text(
              label,
              style: TextStyle(color: scheme.onSurfaceVariant),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
