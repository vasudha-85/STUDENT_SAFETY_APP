import 'package:flutter/material.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  final Map<String, dynamic> student;

  const ProfileScreen({super.key, required this.student});

  void logout(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Student Details",
                style: TextStyle(fontWeight: FontWeight.bold)),

            const SizedBox(height: 10),

            Card(
              child: Column(
                children: [
                  ListTile(title: Text("Name: ${student['name']}")),
                  ListTile(title: Text("Class: ${student['class']}")),
                  ListTile(title: Text("School: ${student['school']}")),
                ],
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
                onPressed: () => logout(context),
                child: const Text("Logout"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
