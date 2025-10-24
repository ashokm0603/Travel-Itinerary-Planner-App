import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/destination.dart';
import '../app_state/app_state.dart';
import '../routes.dart';

class DestinationDetailScreen extends StatelessWidget {
  final String destinationId;
  const DestinationDetailScreen({Key? key, required this.destinationId})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dest = sampleDestinations.firstWhere((d) => d.id == destinationId);
    final isFav = context.watch<AppState>().favorites.contains(dest.id);

    return Scaffold(
      appBar: AppBar(actions: [
        IconButton(
            onPressed: () => context.read<AppState>().toggleFavorite(dest.id),
            icon: Icon(isFav ? Icons.favorite : Icons.favorite_border)),
      ]),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 260,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(dest.images.first, fit: BoxFit.cover),
                  Positioned(
                    left: 16,
                    bottom: 16,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                          color: Colors.black45,
                          borderRadius: BorderRadius.circular(8)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(dest.name,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold)),
                          Text(dest.country,
                              style: const TextStyle(color: Colors.white70)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Overview',
                      style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 8),
                  Text(dest.description),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      ElevatedButton.icon(
                          onPressed: () =>
                              Navigator.pushNamed(context, Routes.map),
                          icon: const Icon(Icons.map),
                          label: const Text('View on Map')),
                      const SizedBox(width: 12),
                      ElevatedButton.icon(
                          onPressed: () => context
                              .read<AppState>()
                              .addToItinerary(ItineraryItem(
                                  id: dest.id,
                                  title: dest.name,
                                  date: DateTime.now())),
                          icon: const Icon(Icons.calendar_today),
                          label: const Text('Plan Trip')),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text('Gallery',
                      style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 120,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, i) => ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(dest.images[i],
                              width: 160, fit: BoxFit.cover)),
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemCount: dest.images.length,
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
