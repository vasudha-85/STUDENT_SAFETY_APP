import 'package:flutter/material.dart';
import '../services/api_service.dart';

class HomeScreen extends StatefulWidget {
  final Map student;

  const HomeScreen({super.key, required this.student});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  String currentRoom = "Loading...";
  String previousRoom = "-";

  @override
  void initState() {
    super.initState();
    loadLocation();
  }

  void loadLocation() async {
    String newLocation =
        await ApiService.getLocation(widget.student["student_id"]);

    setState(() {
      previousRoom = currentRoom;
      currentRoom = newLocation;
    });

    // 🔁 auto refresh every 5 sec (optional)
    Future.delayed(const Duration(seconds: 5), loadLocation);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Tracker"),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 👤 Student Info (DYNAMIC)
            Card(
              child: ListTile(
                leading: const CircleAvatar(
                  child: Icon(Icons.person),
                ),
                title: Text(widget.student["name"]),
                subtitle: Text("Class: ${widget.student["class"]}"),
              ),
            ),

            const SizedBox(height: 20),

            // 📍 CURRENT ROOM
            Card(
              child: ListTile(
                leading: const Icon(Icons.location_on, color: Colors.red),
                title: const Text("Current Location"),
                subtitle: Text(currentRoom),
              ),
            ),

            const SizedBox(height: 20),

            // 🔄 MOVEMENT TRACK
            Card(
              child: ListTile(
                leading: const Icon(Icons.sync_alt, color: Colors.blue),
                title: const Text("Movement"),
                subtitle: Text("$previousRoom ➝ $currentRoom"),
              ),
            ),

            const SizedBox(height: 20),

            // 🗺 UI Layout
            const Text("Campus View",
                style: TextStyle(fontWeight: FontWeight.bold)),

            const SizedBox(height: 10),

            Container(
              height: 150,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text("School Layout"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
