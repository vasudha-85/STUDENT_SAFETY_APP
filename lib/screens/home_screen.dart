import 'package:flutter/material.dart';
import 'map_screen.dart';
import '../services/location_service.dart';
import 'package:geolocator/geolocator.dart';

class HomeScreen extends StatelessWidget {
  final LocationService locationService = LocationService();

  void sendSOS(BuildContext context) async {
    Position? position = await locationService.getLocation();

    if (position != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => MapScreen(
            lat: position.latitude,
            lng: position.longitude,
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Location not available")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: Center(
        child: ElevatedButton(
          onPressed: () => sendSOS(context),
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.all(40),
            backgroundColor: Colors.red,
          ),
          child: Text("SOS", style: TextStyle(fontSize: 24)),
        ),
      ),
    );
  }
}
