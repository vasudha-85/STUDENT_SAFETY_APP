import 'package:flutter/material.dart';
import '../services/api_service.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final confirmPassword = TextEditingController();
  final studentId = TextEditingController();

  bool obscure = true;   // 👁 password visibility
  bool obscureConfirm = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Signup")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: name,
              decoration: const InputDecoration(labelText: "Name"),
            ),

            TextField(
              controller: email,
              decoration: const InputDecoration(labelText: "Email"),
            ),

            // 🔐 PASSWORD FIELD WITH EYE ICON
            TextField(
              controller: password,
              obscureText: obscure,
              decoration: InputDecoration(
                labelText: "Password",
                suffixIcon: IconButton(
                  icon: Icon(
                    obscure ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      obscure = !obscure;
                    });
                  },
                ),
              ),
            ),

            // 🔐 CONFIRM PASSWORD
            TextField(
              controller: confirmPassword,
              obscureText: obscureConfirm,
              decoration: InputDecoration(
                labelText: "Confirm Password",
                suffixIcon: IconButton(
                  icon: Icon(
                    obscureConfirm
                        ? Icons.visibility
                        : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      obscureConfirm = !obscureConfirm;
                    });
                  },
                ),
              ),
            ),

            TextField(
              controller: studentId,
              decoration: const InputDecoration(labelText: "Student ID"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              child: const Text("Signup"),
              onPressed: () async {

                // 🔴 VALIDATION
                if (password.text != confirmPassword.text) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Passwords do not match")),
                  );
                  return;
                }

                var result = await ApiService.signup(
                  name.text,
                  email.text,
                  password.text,
                  studentId.text,
                );

                if (result["error"] != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(result["error"])),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Signup Successful")),
                  );

                  Navigator.pop(context);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
