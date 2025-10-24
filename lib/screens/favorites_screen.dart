import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state/app_state.dart';
import '../models/destination.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final favIds = context.watch<AppState>().favorites;
    final favs = sampleDestinations.where((d) => favIds.contains(d.id)).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: favs.isEmpty
          ? const Center(child: Text('No favorites yet'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: favs.length,
              itemBuilder: (context, i) {
                final d = favs[i];
                return ListTile(
                  leading: ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.network(d.images.first, width: 56, fit: BoxFit.cover)),
                  title: Text(d.name),
                  subtitle: Text(d.country),
                  trailing: IconButton(onPressed: () => context.read<AppState>().toggleFavorite(d.id), icon: const Icon(Icons.delete)),
                );
              },
            ),
    );
  }
}