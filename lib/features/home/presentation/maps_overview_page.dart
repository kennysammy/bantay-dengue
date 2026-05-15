import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../core/providers/app_providers.dart';

class MapsOverviewPage extends ConsumerStatefulWidget {
  const MapsOverviewPage({super.key});

  @override
  ConsumerState<MapsOverviewPage> createState() => _MapsOverviewPageState();
}

class _MapsOverviewPageState extends ConsumerState<MapsOverviewPage> {
  Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _loadPoints();
  }

  Future<void> _loadPoints() async {
    final points = await ref.read(mapsServiceProvider).loadPoints();
    setState(() {
      _markers = points
          .map(
            (p) => Marker(
              markerId: MarkerId(p.name),
              position: LatLng(p.lat, p.lng),
              infoWindow: InfoWindow(title: p.name, snippet: p.type),
            ),
          )
          .toSet();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Area Health Map')),
      body: GoogleMap(
        initialCameraPosition: const CameraPosition(target: LatLng(10.692, 122.553), zoom: 12),
        markers: _markers,
      ),
    );
  }
}
