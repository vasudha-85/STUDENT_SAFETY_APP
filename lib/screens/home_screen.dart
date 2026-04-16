import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final String studentName = "Rahul";
  final String studentClass = "8th Grade";
  final String currentRoom = "Room 204";
  final String previousRoom = "Room 201";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Student Tracker"),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 👤 Student Info Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                leading: CircleAvatar(
                  radius: 25,
                  child: Icon(Icons.person),
                ),
                title: Text(studentName,
                    style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text("Class: $studentClass"),
              ),
            ),

            SizedBox(height: 20),

            // 📍 Movement Tracker
            Card(
              elevation: 4,
              child: ListTile(
                leading: Icon(Icons.sync_alt, color: Colors.blue),
                title: Text("Movement"),
                subtitle: Text("$previousRoom ➝ $currentRoom"),
              ),
            ),

            SizedBox(height: 20),

            // 🗺 Mini Campus View (UI only)
            Text("Campus View",
                style: TextStyle(fontWeight: FontWeight.bold)),

            SizedBox(height: 10),

            Container(
              height: 150,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Stack(
                children: [
                  Center(child: Text("School Layout")),

                  // 🔴 Student Dot
                  Positioned(
                    top: 60,
                    left: 120,
                    child: CircleAvatar(
                      radius: 8,
                      backgroundColor: Colors.red,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
