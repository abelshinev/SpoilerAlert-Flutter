import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  final VoidCallback onSuccess;

  const LoginScreen({super.key, required this.onSuccess});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const TextField(
              decoration: InputDecoration(hintText: "Email or Username"),
            ),
            const SizedBox(height: 20),
            const TextField(
              obscureText: true,
              decoration: InputDecoration(hintText: "Password"),
            ),

            const Spacer(),

            ElevatedButton(
              onPressed: onSuccess, // 👈 directly logs in
              child: const Text("Login"),
            )
          ],
        ),
      ),
    );
  }
}