class MapPoint {
  const MapPoint({required this.name, required this.lat, required this.lng, required this.type});
  final String name;
  final double lat;
  final double lng;
  final String type;
}

class MapsService {
  Future<List<MapPoint>> loadPoints() async {
    return const [
      MapPoint(name: 'District Hospital', lat: 10.692, lng: 122.553, type: 'hospital'),
      MapPoint(name: 'Barangay Health Center', lat: 10.689, lng: 122.550, type: 'health_center'),
      MapPoint(name: 'Hotspot Zone A', lat: 10.695, lng: 122.547, type: 'hotspot'),
      MapPoint(name: 'Flood-prone Creek', lat: 10.697, lng: 122.560, type: 'flood_prone'),
    ];
  }
}
