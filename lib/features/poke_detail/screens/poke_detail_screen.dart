import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:poke_lib/core/network/api_endpoints.dart';
import 'package:poke_lib/core/network/api_error.dart';
import 'package:poke_lib/core/theme/poke_colors.dart';
import 'package:poke_lib/core/utils/string_ext.dart';
import 'package:poke_lib/core/widgets/poke_error_view.dart';
import 'package:poke_lib/core/widgets/poke_favorite_button.dart';
import 'package:poke_lib/core/widgets/poke_type_badge.dart';
import 'package:poke_lib/features/poke_detail/repositories/models/poke_detail.dart';

import 'providers/poke_detail_provider.dart';
import 'widgets/poke_evolution_tab.dart';
import 'widgets/poke_stats_tab.dart';

class PokeDetailScreen extends ConsumerWidget {
  const PokeDetailScreen({super.key, required this.id, this.name, this.color});

  final int id;
  final String? name; // From preview card; null when opened via deep link
  final Color? color; // Initial color before detail data arrives

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(pokeDetailProvider(id));
    final data = detail.asData?.value;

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
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: PokeFavoriteButton(id: id, size: 34),
            ),
          ],
        ),
        body: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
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
                                          for (final typeName in data.types)
                                            PokeTypeBadge(type: typeName),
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
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Hero(
                      tag: 'poke-$id',
                      child: CachedNetworkImage(
                        imageUrl: ApiEndpoints.artwork(id),
                        height: 190,
                        fit: BoxFit.contain,
                        errorWidget: (_, _, _) => const Icon(
                          Icons.broken_image,
                          size: 80,
                          color: Colors.white54,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            DraggableScrollableSheet(
              initialChildSize: 0.58,
              minChildSize: 0.48,
              maxChildSize: 0.92,
              snap: true,
              snapSizes: const [0.58, 0.92],
              builder: (context, scrollController) {
                return Material(
                  color: theme.colorScheme.surface,
                  elevation: 8,
                  shadowColor: Colors.black38,
                  clipBehavior: Clip.antiAlias,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                  ),
                  child: detail.when(
                    loading: () => ListView(
                      controller: scrollController,
                      children: const [
                        _DragHandle(),
                        SizedBox(height: 80),
                        Center(child: CircularProgressIndicator()),
                      ],
                    ),
                    error: (error, _) => ListView(
                      controller: scrollController,
                      children: [
                        const _DragHandle(),
                        const SizedBox(height: 60),
                        PokeErrorView(
                          message: friendlyError(error),
                          onRetry: () => ref.invalidate(pokeDetailProvider(id)),
                        ),
                      ],
                    ),
                    data: (pokeDetail) => _DetailDrawer(
                      detail: pokeDetail,
                      id: id,
                      scrollController: scrollController,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailDrawer extends StatefulWidget {
  const _DetailDrawer({
    required this.detail,
    required this.id,
    required this.scrollController,
  });

  final PokeDetail detail;
  final int id;
  final ScrollController scrollController;

  @override
  State<_DetailDrawer> createState() => _DetailDrawerState();
}

class _DetailDrawerState extends State<_DetailDrawer>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _DragHandle(),
        TabBar(
          controller: _tabController,
          onTap: (_) => setState(() {}),
          tabs: const [
            Tab(text: 'About'),
            Tab(text: 'Stats'),
            Tab(text: 'Evolution'),
          ],
        ),
        Expanded(
          child: Builder(
            builder: (context) {
              switch (_tabController.index) {
                case 1:
                  return PokeStatsTab(
                    detail: widget.detail,
                    controller: widget.scrollController,
                  );
                case 2:
                  return PokeEvolutionTab(
                    id: widget.id,
                    controller: widget.scrollController,
                  );
                default:
                  return _AboutTab(
                    detail: widget.detail,
                    controller: widget.scrollController,
                  );
              }
            },
          ),
        ),
      ],
    );
  }
}

class _DragHandle extends StatelessWidget {
  const _DragHandle();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.only(top: 12, bottom: 8),
        width: 44,
        height: 5,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.outlineVariant,
          borderRadius: BorderRadius.circular(2.5),
        ),
      ),
    );
  }
}

class _AboutTab extends StatelessWidget {
  const _AboutTab({required this.detail, this.controller});
  final PokeDetail detail;
  final ScrollController? controller;

  @override
  Widget build(BuildContext context) {
    return ListView(
      controller: controller,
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
          detail.abilities.map((ability) => ability.prettified).join(', '),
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
