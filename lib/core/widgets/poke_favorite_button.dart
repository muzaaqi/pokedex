import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:poke_lib/core/providers/favorites_provider.dart';

/// Tombol favorit berbentuk lingkaran dengan latar belakang solid.
class PokeFavoriteButton extends ConsumerWidget {
  const PokeFavoriteButton({
    super.key,
    required this.id,
    this.size = 28.0,
    this.iconSize,
    this.backgroundColor,
    this.activeColor = const Color(0xFFE53935),
    this.inactiveColor = const Color(0xFF757575),
    this.elevation = 1.0,
  });

  final int id;
  final double size;
  final double? iconSize;
  final Color? backgroundColor;
  final Color activeColor;
  final Color inactiveColor;
  final double elevation;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFav = ref.watch(
      favoritesProvider.select((favoriteIds) => favoriteIds.contains(id)),
    );

    final effectiveIconSize = iconSize ?? (size * 0.56);

    return Material(
      color: backgroundColor ?? Colors.white,
      shape: const CircleBorder(),
      elevation: elevation,
      shadowColor: Colors.black12,
      clipBehavior: Clip.antiAlias,
      child: Tooltip(
        message: isFav ? 'Hapus dari favorit' : 'Tambah ke favorit',
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: () => ref.read(favoritesProvider.notifier).toggle(id),
          child: SizedBox(
            width: size,
            height: size,
            child: Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                transitionBuilder: (child, animation) =>
                    ScaleTransition(scale: animation, child: child),
                child: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  key: ValueKey(isFav),
                  size: effectiveIconSize,
                  color: isFav ? activeColor : inactiveColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
