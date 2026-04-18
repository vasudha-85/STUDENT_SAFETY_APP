import 'package:flutter/material.dart';
import 'main_screen.dart';
import '../services/api_service.dart';
import 'signup_screen.dart';

class LoginScreen extends StatelessWidget {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: email,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            TextField(
              controller: password,
              decoration: const InputDecoration(labelText: "Password"),
              obscureText: true,
            ),
            const SizedBox(height: 20),

            // 🔹 LOGIN BUTTON
            ElevatedButton(
              child: const Text("Login"),
              onPressed: () async {
                  FocusScope.of(context).unfocus();
                var result = await ApiService.login(
                  email.text,
                  password.text,
                );
                print(result);

                if (result["error"] != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(result["error"])),
                  );
                } else {
                  var student = result["student"];

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MainScreen(student: student),
                    ),
                  );
                }
              },
            ),

            const SizedBox(height: 20),

            // 🔹 SIGNUP LINK (THIS WAS MISSING)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Don't have an account? "),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SignupScreen(),
                      ),
                    );
                  },
                  child: const Text("Signup"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
