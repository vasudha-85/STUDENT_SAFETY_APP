import 'package:flutter/material.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  void logout(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 👤 Parent Info
            Card(
              child: ListTile(
                leading: Icon(Icons.email),
                title: Text("parent@gmail.com"),
                subtitle: Text("Parent Account"),
              ),
            ),

            SizedBox(height: 20),

            Text("Student Details",
                style: TextStyle(fontWeight: FontWeight.bold)),

            SizedBox(height: 10),

            Card(
              child: Column(
                children: [
                  ListTile(title: Text("Name: Rahul")),
                  ListTile(title: Text("Class: 8th Grade")),
                  ListTile(title: Text("School: ABC School")),
                ],
              ),
            ),

            Spacer(),

            // 🚪 Logout Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: EdgeInsets.all(14),
                ),
                onPressed: () => logout(context),
                child: Text("Logout"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
