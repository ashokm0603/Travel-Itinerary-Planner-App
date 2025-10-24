import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../models/destination.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Map View')),
      body: FlutterMap(
        options: MapOptions(
          initialCameraFit: CameraFit.bounds(
            bounds: LatLngBounds(
              const LatLng(-60, -180),
              const LatLng(85, 180),
            ),
          ),
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
            subdomains: const ['a', 'b', 'c'],
          ),
          MarkerLayer(
            markers: sampleDestinations
                .map((d) => Marker(
                      point: LatLng(d.lat, d.lng),
                      width: 80,
                      height: 80,
                      alignment: Alignment.center,
                      child: GestureDetector(
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Clicked: ${d.name}')),
                          );
                        },
                        child: const Icon(
                          Icons.place,
                          size: 36,
                          color: Colors.red,
                        ),
                      ),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }
}
