import 'package:flutter/material.dart';

class PokeSkeleton extends StatefulWidget {
  const PokeSkeleton({
    super.key,
    this.width,
    required this.height,
    this.radius = 8,
  });
  final double? width;
  final double height;
  final double radius;

  @override
  State<PokeSkeleton> createState() => _PokeSkeletonState();
}

class _PokeSkeletonState extends State<PokeSkeleton>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: Tween(
        begin: 0.35,
        end: 1.0,
      ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut)),
      child: Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.25),
          borderRadius: BorderRadius.circular(widget.radius),
        ),
      ),
    );
  }
}
