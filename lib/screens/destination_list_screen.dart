import 'package:flutter/material.dart';
import '../models/destination.dart';
import '../widgets/destination_card.dart';
import '../routes.dart';

class DestinationListScreen extends StatelessWidget {
  final String? category;
  const DestinationListScreen({Key? key, this.category}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final list = category == null
        ? sampleDestinations
        : sampleDestinations.where((d) => d.category == category).toList();

    return Scaffold(
      appBar: AppBar(title: Text(category ?? 'All Destinations')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: list.length,
        itemBuilder: (context, index) {
          final dest = list[index];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: DestinationCard(
              destination: dest,
              onTap: () => Navigator.pushNamed(context, Routes.destinationDetail, arguments: {'id': dest.id}),
            ),
          );
        },
      ),
    );
  }
}