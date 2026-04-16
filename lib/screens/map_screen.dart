import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreen extends StatelessWidget {
  final double lat;
  final double lng;

  MapScreen({required this.lat, required this.lng});

  @override
  Widget build(BuildContext context) {
    LatLng location = LatLng(lat, lng);

    return Scaffold(
      appBar: AppBar(title: Text("Your Location")),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: location,
          zoom: 15,
        ),
        markers: {
          Marker(
            markerId: MarkerId("current"),
            position: location,
          ),
        },
      ),
    );
  }
}
