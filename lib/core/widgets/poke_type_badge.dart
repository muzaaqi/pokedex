import 'package:flutter/material.dart';

class PokeTypeBadge extends StatelessWidget {
  const PokeTypeBadge({super.key, required this.type});
  final String type;

  @override
  Widget build(BuildContext context) {
    final label = type[0].toUpperCase() + type.substring(1);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
