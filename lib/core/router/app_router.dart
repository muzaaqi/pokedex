import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:poke_lib/core/router/poke_preview.dart';
import 'package:poke_lib/features/poke_detail/screens/poke_detail_screen.dart';
import 'package:poke_lib/features/poke_list/screens/poke_list_screen.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const PokeListScreen(),
    ),
    GoRoute(
      path: '/pokemon/:id',
      builder: (context, state) {
        final id = int.tryParse(state.pathParameters['id'] ?? '');
        if (id == null) {
          return const Scaffold(body: Center(child: Text('ID tidak valid')));
        }
        final preview = state.extra as PokePreview?;
        return PokeDetailScreen(
          id: id,
          name: preview?.name,
          color: preview?.color,
        );
      },
    ),
  ],
);
