import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:poke_lib/core/network/api_error.dart';
import 'package:poke_lib/core/providers/favorites_provider.dart';
import 'package:poke_lib/core/theme/app_theme.dart';
import 'package:poke_lib/core/widgets/poke_error_view.dart';
import 'package:poke_lib/features/poke_list/repositories/poke_list_repository.dart';

import 'poke_filters.dart';
import 'providers/poke_list_provider.dart';
import 'widgets/poke_card.dart';
import 'widgets/poke_filter_bar.dart';

class PokeListScreen extends ConsumerStatefulWidget {
  const PokeListScreen({super.key});

  @override
  ConsumerState<PokeListScreen> createState() => _PokeListScreenState();
}

class _PokeListScreenState extends ConsumerState<PokeListScreen> {
  final _search = TextEditingController();
  final _scroll = ScrollController();

  String _query = '';
  String? _type;
  bool _favOnly = false;
  PokeSort _sort = PokeSort.number;
  bool _showTop = false;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      final show = _scroll.hasClients && _scroll.offset > 600;
      if (show != _showTop) setState(() => _showTop = show);
    });
  }

  @override
  void dispose() {
    _search.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _jumpTop() {
    if (_scroll.hasClients) _scroll.jumpTo(0);
  }

  Future<void> _refresh() async {
    await ref.read(pokeListRepositoryProvider).clearListCache();
    ref.invalidate(pokeListProvider);
    await ref.read(pokeListProvider.future);
  }

  @override
  Widget build(BuildContext context) {
    final list = ref.watch(pokeListProvider);
    final favorites = ref.watch(favoritesProvider);
    final typeAsync = _type == null
        ? null
        : ref.watch(pokeTypeMembersProvider(_type!));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokédex'),
        actions: [
          PopupMenuButton<PokeSort>(
            icon: const Icon(Icons.sort),
            tooltip: 'Sort',
            initialValue: _sort,
            onSelected: (selectedSort) {
              setState(() => _sort = selectedSort);
              _jumpTop();
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: PokeSort.number, child: Text('Number')),
              PopupMenuItem(value: PokeSort.nameAsc, child: Text('Name A–Z')),
              PopupMenuItem(value: PokeSort.nameDesc, child: Text('Name Z–A')),
            ],
          ),
        ],
      ),
      body: list.when(
        skipLoadingOnReload: true,
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => PokeErrorView(
          message: friendlyError(error),
          onRetry: () => ref.invalidate(pokeListProvider),
        ),
        data: (items) {
          final shown = sortPokemon(
            filterPokemon(
              items,
              query: _query,
              typeIds: typeAsync?.asData?.value,
              favoriteIds: _favOnly ? favorites : null,
            ),
            _sort,
          );

          final Widget content;
          if (typeAsync != null && typeAsync.isLoading) {
            content = const Center(child: CircularProgressIndicator());
          } else if (typeAsync != null && typeAsync.hasError) {
            content = PokeErrorView(
              message: friendlyError(typeAsync.error!),
              onRetry: () => ref.invalidate(pokeTypeMembersProvider(_type!)),
            );
          } else if (shown.isEmpty) {
            content = Center(
              child: Text(
                _favOnly && favorites.isEmpty
                    ? 'No favorites yet'
                    : 'No matching Pokémon found',
              ),
            );
          } else {
            content = RefreshIndicator(
              onRefresh: _refresh,
              child: ListView.separated(
                controller: _scroll,
                physics: const AlwaysScrollableScrollPhysics(),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                // Large bottom padding so the last card is not obscured by the search bar
                padding: const EdgeInsets.fromLTRB(12, 4, 12, 96),
                itemCount: shown.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (_, i) =>
                    PokeCard(key: ValueKey(shown[i].id), item: shown[i]),
              ),
            );
          }

          return Column(
            children: [
              PokeFilterBar(
                selectedType: _type,
                favoritesOnly: _favOnly,
                onTypeChanged: (selectedType) {
                  setState(() => _type = selectedType);
                  _jumpTop();
                },
                onFavoritesChanged: (isFavoritesOnly) {
                  setState(() => _favOnly = isFavoritesOnly);
                  _jumpTop();
                },
              ),
              Expanded(
                child: Stack(
                  children: [
                    content,
                    if (_showTop && shown.isNotEmpty)
                      Positioned(
                        right: 16,
                        bottom: 80 + MediaQuery.paddingOf(context).bottom,
                        child: FloatingActionButton.small(
                          heroTag: null,
                          onPressed: () {
                            if (_scroll.hasClients) {
                              _scroll.animateTo(
                                0,
                                duration: const Duration(milliseconds: 400),
                                curve: Curves.easeOut,
                              );
                            }
                          },
                          child: const Icon(Icons.keyboard_arrow_up),
                        ),
                      ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: SafeArea(
                        minimum: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                        child: SearchBar(
                          controller: _search,
                          hintText: 'Search by name or number...',
                          elevation: const WidgetStatePropertyAll(6),
                          shape: WidgetStatePropertyAll(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                AppTheme.radius,
                              ),
                            ),
                          ),
                          leading: const Icon(Icons.search),
                          textInputAction: TextInputAction.search,
                          trailing: [
                            if (_query.isNotEmpty)
                              IconButton(
                                icon: const Icon(Icons.close),
                                onPressed: () {
                                  _search.clear();
                                  setState(() => _query = '');
                                },
                              ),
                          ],
                          onChanged: (searchQuery) {
                            setState(() => _query = searchQuery);
                            _jumpTop();
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
